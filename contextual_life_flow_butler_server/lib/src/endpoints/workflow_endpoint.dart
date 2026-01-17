import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Handles all workflow CRUD operations.
/// Requires authentication for all methods.
class WorkflowEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new workflow for the authenticated user.
  /// Returns the ID of the created workflow.
  Future<int> createWorkflow(Session session, Workflow workflow) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required');
    }

    final userId = int.parse(authInfo.userIdentifier);

    // Set server-controlled fields
    workflow.ownerId = userId;
    workflow.createdAt = DateTime.now();
    workflow.updatedAt = DateTime.now();

    // CRITICAL FIX: insertRow returns the inserted row WITH the ID
    // The original object does NOT have its ID set
    final insertedWorkflow = await Workflow.db.insertRow(session, workflow);

    // Return the ID from the INSERTED row, not the original
    return insertedWorkflow.id!;
  }

  /// Updates an existing workflow owned by the authenticated user.
  Future<bool> updateWorkflow(Session session, Workflow workflow) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      return false;
    }

    if (workflow.id == null) {
      return false;
    }

    final userId = int.parse(authInfo.userIdentifier);

    final existing = await Workflow.db.findById(session, workflow.id!);
    if (existing == null || existing.ownerId != userId) {
      return false;
    }

    workflow.ownerId = userId;
    workflow.updatedAt = DateTime.now();

    await Workflow.db.updateRow(session, workflow);
    return true;
  }

  /// Deletes a workflow owned by the authenticated user.
  Future<bool> deleteWorkflow(Session session, int id) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      return false;
    }

    final userId = int.parse(authInfo.userIdentifier);

    final workflow = await Workflow.db.findById(session, id);
    if (workflow == null || workflow.ownerId != userId) {
      return false;
    }

    await Workflow.db.deleteRow(session, workflow);
    return true;
  }

  /// Returns all workflows owned by the authenticated user.
  Future<List<Workflow>> getWorkflows(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      return [];
    }

    final userId = int.parse(authInfo.userIdentifier);

    return await Workflow.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
  }
}
