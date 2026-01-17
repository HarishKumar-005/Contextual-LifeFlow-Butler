import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'serverpod_provider.dart';
import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';

/// Provider for fetching execution logs from Serverpod.
/// This is the source of truth for persistent logs.
final serverLogsProvider = FutureProvider<List<ExecutionLog>>((ref) async {
  final serverpod = ref.read(serverpodProvider);
  try {
    return await serverpod.client.execution.getRecentLogs(limit: 50);
  } catch (e) {
    return [];
  }
});

/// Combined execution logs provider.
/// Merges in-memory logs (for instant feedback) with server logs (for persistence).
class ExecutionLogNotifier extends StateNotifier<List<ExecutionLogEntry>> {
  ExecutionLogNotifier() : super([]);

  /// Add a local log entry (for instant UI feedback)
  void addLocalLog({
    required int workflowId,
    required String workflowName,
    required String triggerType,
    required String message,
    String status = 'success',
  }) {
    final log = ExecutionLogEntry(
      id: 'local_${DateTime.now().millisecondsSinceEpoch}',
      workflowId: workflowId,
      workflowName: workflowName,
      triggerType: triggerType,
      status: status,
      message: message,
      executedAt: DateTime.now(),
      isLocal: true,
    );

    state = [log, ...state];

    if (state.length > 100) {
      state = state.sublist(0, 100);
    }
  }

  /// Merge server logs with local logs
  void syncWithServerLogs(List<ExecutionLog> serverLogs) {
    final serverLogEntries = serverLogs
        .map((log) => ExecutionLogEntry(
              id: 'server_${log.id}',
              workflowId: log.workflowId,
              workflowName: log.output ?? 'Unknown',
              triggerType: log.triggerType.name,
              status: log.status,
              message: log.output ?? '',
              executedAt: log.executedAt,
              isLocal: false,
            ))
        .toList();

    // Merge: local logs + server logs not already present
    final existingServerIds =
        state.where((l) => !l.isLocal).map((l) => l.id).toSet();

    final newServerLogs = serverLogEntries
        .where((l) => !existingServerIds.contains(l.id))
        .toList();

    // Combine and sort by time
    final allLogs = [...state, ...newServerLogs];
    allLogs.sort((a, b) => b.executedAt.compareTo(a.executedAt));

    state = allLogs.take(100).toList();
  }

  void clear() {
    state = [];
  }
}

/// Unified execution log entry
class ExecutionLogEntry {
  final String id;
  final int workflowId;
  final String workflowName;
  final String triggerType;
  final String status;
  final String message;
  final DateTime executedAt;
  final bool isLocal;

  ExecutionLogEntry({
    required this.id,
    required this.workflowId,
    required this.workflowName,
    required this.triggerType,
    required this.status,
    required this.message,
    required this.executedAt,
    required this.isLocal,
  });
}

/// Provider for execution logs
final executionLogsProvider =
    StateNotifierProvider<ExecutionLogNotifier, List<ExecutionLogEntry>>((ref) {
  return ExecutionLogNotifier();
});

/// Observer that syncs server logs when app resumes
class AppLifecycleLogSync extends WidgetsBindingObserver {
  final WidgetRef ref;

  AppLifecycleLogSync(this.ref);

  void register() {
    WidgetsBinding.instance.addObserver(this);
    // Initial sync
    _syncLogs();
  }

  void unregister() {
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncLogs();
    }
  }

  Future<void> _syncLogs() async {
    try {
      final serverpod = ref.read(serverpodProvider);
      final serverLogs =
          await serverpod.client.execution.getRecentLogs(limit: 50);
      ref.read(executionLogsProvider.notifier).syncWithServerLogs(serverLogs);
    } catch (e) {
      // Ignore sync errors
    }
  }
}

// Legacy compatibility aliases
typedef DemoExecutionLog = ExecutionLogEntry;
typedef DemoLogNotifier = ExecutionLogNotifier;
final demoLogsProvider = executionLogsProvider;
