import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../shared/providers/demo_log_provider.dart';
import '../../../shared/providers/serverpod_provider.dart';
import '../../../shared/widgets/root_shell.dart';

class MonitorScreen extends ConsumerStatefulWidget {
  const MonitorScreen({super.key});

  @override
  ConsumerState<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends ConsumerState<MonitorScreen>
    with WidgetsBindingObserver {
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _syncLogs();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncLogs();
    }
  }

  Future<void> _syncLogs() async {
    setState(() => _isRefreshing = true);
    try {
      final serverpod = ref.read(serverpodProvider);
      final serverLogs =
          await serverpod.client.execution.getRecentLogs(limit: 50);
      ref.read(executionLogsProvider.notifier).syncWithServerLogs(serverLogs);
    } catch (e) {
      // Ignore sync errors
    }
    if (mounted) {
      setState(() => _isRefreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final logs = ref.watch(executionLogsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity History'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          if (_isRefreshing)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _syncLogs,
              tooltip: 'Sync',
            ),
          if (logs.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () {
                ref.read(executionLogsProvider.notifier).clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('History cleared'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              tooltip: 'Clear',
            ),
        ],
      ),
      body: logs.isEmpty
          ? _buildEmptyState(context, ref)
          : RefreshIndicator(
              onRefresh: _syncLogs,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  final log = logs[index];
                  return _StoryCard(log: log);
                },
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history,
                size: 56,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No activity yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'When automations run, you\'ll see proof here.\nScheduled automations sync when you open the app.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, height: 1.4),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                ref.read(navigationIndexProvider.notifier).state = 1;
              },
              icon: const Icon(Icons.bolt),
              label: const Text('GO TO ACTIVATE'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Story-style execution log card
class _StoryCard extends StatelessWidget {
  final ExecutionLogEntry log;
  const _StoryCard({required this.log});

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('h:mm a');
    final dateFormat = DateFormat('EEEE, MMM d');
    final isSuccess = log.status == 'success';
    final isScheduled = log.triggerType == 'time';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Status + Time
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isSuccess
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isSuccess ? Icons.check_circle : Icons.warning,
                    color: isSuccess ? Colors.green : Colors.orange,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        log.workflowName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${dateFormat.format(log.executedAt)} at ${timeFormat.format(log.executedAt)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Story: What happened
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trigger source
                  Row(
                    children: [
                      Icon(
                        isScheduled ? Icons.schedule : Icons.touch_app,
                        size: 16,
                        color: Colors.deepPurple,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isScheduled
                            ? 'Triggered automatically (Scheduled)'
                            : 'Triggered manually by you',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.deepPurple.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // What actions ran
                  Row(
                    children: [
                      _ActionResult(icon: Icons.volume_off, label: 'Silent'),
                      const SizedBox(width: 8),
                      _ActionResult(icon: Icons.vibration, label: 'Vibrate'),
                      const SizedBox(width: 8),
                      _ActionResult(icon: Icons.notifications, label: 'Notify'),
                    ],
                  ),
                ],
              ),
            ),

            // Story summary (human-readable)
            const SizedBox(height: 12),
            Text(
              _buildStoryText(log, isScheduled),
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _buildStoryText(ExecutionLogEntry log, bool isScheduled) {
    final timeFormat = DateFormat('h:mm a');
    final time = timeFormat.format(log.executedAt);

    if (isScheduled) {
      return 'Your phone entered ${log.workflowName} mode automatically at $time. '
          'Silent mode was enabled, device vibrated to confirm, and a notification was shown.';
    } else {
      return 'You activated ${log.workflowName} at $time. '
          'Your phone switched to silent mode with vibration confirmation.';
    }
  }
}

class _ActionResult extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionResult({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.green.shade700),
          const SizedBox(width: 4),
          Text(
            '✓ $label',
            style: TextStyle(
                fontSize: 11,
                color: Colors.green.shade700,
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
