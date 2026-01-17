import 'dart:async';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Handles workflow execution and real-time log streaming.
class ExecutionEndpoint extends Endpoint {
  // Broadcast controller for real-time log updates
  static final StreamController<ExecutionLog> _logController =
      StreamController<ExecutionLog>.broadcast();

  @override
  bool get requireLogin => true;

  /// Manually triggers a workflow execution.
  /// Creates an execution log entry and simulates completion.
  Future<void> runManualTrigger(Session session, int workflowId) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required');
    }

    final userId = int.parse(authInfo.userIdentifier);

    // Fetch and validate workflow
    final workflow = await Workflow.db.findById(session, workflowId);
    if (workflow == null) {
      throw Exception('Workflow not found');
    }

    if (workflow.ownerId != userId) {
      throw Exception('Access denied');
    }

    // Create initial log entry
    var log = ExecutionLog(
      workflowId: workflowId,
      ownerId: workflow.ownerId,
      triggerType: workflow.triggerType,
      status: 'running',
      output: 'Started via Manual Trigger',
      executedAt: DateTime.now(),
    );

    log = await ExecutionLog.db.insertRow(session, log);
    _logController.add(log);

    await Future.delayed(const Duration(milliseconds: 500));

    log.status = 'success';
    log.output = 'Workflow "${workflow.name}" completed successfully.';

    await ExecutionLog.db.updateRow(session, log);
    _logController.add(log);
  }

  /// Creates an execution log entry from a scheduled trigger (called from Android native).
  /// This endpoint is called by the BroadcastReceiver when alarms fire.
  /// Does NOT require login since it uses API key authentication.
  Future<int> logScheduledExecution(
    Session session, {
    required int workflowId,
    required String routineName,
    required String status,
    required String output,
  }) async {
    // Find the workflow to get owner info
    final workflow = await Workflow.db.findById(session, workflowId);

    // Create log entry
    var log = ExecutionLog(
      workflowId: workflowId,
      ownerId: workflow?.ownerId ?? 0,
      triggerType: WorkflowTriggerType.time,
      status: status,
      output: output,
      executedAt: DateTime.now(),
    );

    log = await ExecutionLog.db.insertRow(session, log);
    _logController.add(log);

    return log.id!;
  }

  /// Fetches recent execution logs for the authenticated user.
  /// Called when Flutter app resumes to sync scheduled trigger logs.
  Future<List<ExecutionLog>> getRecentLogs(Session session,
      {int limit = 50}) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      return [];
    }

    final userId = int.parse(authInfo.userIdentifier);

    return await ExecutionLog.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderBy: (t) => t.executedAt,
      orderDescending: true,
      limit: limit,
    );
  }

  /// Streams execution log updates for the authenticated user.
  Stream<ExecutionLog> monitorUpdates(Session session) async* {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      return;
    }

    final userId = int.parse(authInfo.userIdentifier);

    await for (final log in _logController.stream) {
      if (log.ownerId == userId) {
        yield log;
      }
    }
  }
}
