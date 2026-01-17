import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';
import '../../../shared/providers/serverpod_provider.dart';

/// Provider for the raw execution log stream from the server.
final executionLogStreamProvider = StreamProvider<ExecutionLog>((ref) {
  final serverpod = ref.watch(serverpodProvider);

  return serverpod.client.execution
      .monitorUpdates()
      .handleError((error, stackTrace) {
    print('ExecutionLog stream error: $error');
  });
});

/// State notifier that accumulates logs into a list.
class RecentLogsNotifier extends StateNotifier<List<ExecutionLog>> {
  RecentLogsNotifier() : super([]);

  void addLog(ExecutionLog log) {
    state = [log, ...state];

    if (state.length > 100) {
      state = state.sublist(0, 100);
    }
  }

  void clear() {
    state = [];
  }
}

/// Provider for the accumulated logs list.
final recentLogsProvider =
    StateNotifierProvider<RecentLogsNotifier, List<ExecutionLog>>((ref) {
  final notifier = RecentLogsNotifier();

  ref.listen<AsyncValue<ExecutionLog>>(
    executionLogStreamProvider,
    (previous, next) {
      if (next.hasValue) {
        notifier.addLog(next.value!);
      }
    },
  );

  return notifier;
});
