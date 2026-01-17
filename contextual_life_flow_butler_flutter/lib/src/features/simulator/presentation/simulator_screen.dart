import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';
import '../../dashboard/providers/workflow_providers.dart';
import '../../../shared/providers/serverpod_provider.dart';
import '../../../shared/providers/demo_log_provider.dart';
import '../../../shared/services/automation_service.dart';
import '../../../shared/widgets/root_shell.dart';

class SimulatorScreen extends ConsumerStatefulWidget {
  const SimulatorScreen({super.key});

  @override
  ConsumerState<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends ConsumerState<SimulatorScreen> {
  bool _hasPermissions = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final status = await AutomationService.checkAllPermissions();
    if (mounted) {
      setState(() => _hasPermissions = status.allGranted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final workflows = ref.watch(workflowListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activate'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(
              _hasPermissions ? Icons.check_circle : Icons.warning,
              color: _hasPermissions ? Colors.green.shade300 : Colors.orange,
            ),
            onPressed:
                _hasPermissions ? null : () => context.go('/permissions'),
            tooltip: _hasPermissions
                ? 'All permissions granted'
                : 'Grant permissions',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade400,
                  Colors.deepPurple.shade600
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.bolt, color: Colors.white, size: 40),
                const SizedBox(height: 12),
                const Text(
                  'Manual Activation',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Trigger your automations instantly',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          if (!_hasPermissions) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber, color: Colors.orange),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Permissions required for full automation',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/permissions'),
                    child: const Text('FIX'),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),
          const Text(
            'Your Automations',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          workflows.when(
            data: (list) => list.isEmpty
                ? _buildEmptyState(context)
                : Column(
                    children: list
                        .map((w) => _WorkflowCard(
                              workflow: w,
                              hasPermissions: _hasPermissions,
                            ))
                        .toList(),
                  ),
            error: (err, _) => Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.error, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(child: Text('Error: $err')),
                  ],
                ),
              ),
            ),
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: CircularProgressIndicator(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(Icons.auto_awesome, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text(
            'No automations yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first life situation automation',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => context.push('/builder'),
            icon: const Icon(Icons.add),
            label: const Text('Create Automation'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkflowCard extends ConsumerStatefulWidget {
  final Workflow workflow;
  final bool hasPermissions;

  const _WorkflowCard({
    required this.workflow,
    required this.hasPermissions,
  });

  @override
  ConsumerState<_WorkflowCard> createState() => _WorkflowCardState();
}

class _WorkflowCardState extends ConsumerState<_WorkflowCard> {
  bool _isRunning = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _iconForTrigger(widget.workflow.triggerType),
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.workflow.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.volume_off,
                              size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            'Silent • Vibrate • Notify',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isRunning ? null : _activate,
                icon: _isRunning
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.play_arrow),
                label: Text(_isRunning ? 'ACTIVATING...' : 'ACTIVATE NOW'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _activate() async {
    setState(() => _isRunning = true);

    try {
      final result =
          await AutomationService.activateWorkMode(widget.workflow.name);

      try {
        final serverpod = ref.read(serverpodProvider);
        await serverpod.client.execution.runManualTrigger(widget.workflow.id!);
      } catch (_) {}

      ref.read(executionLogsProvider.notifier).addLocalLog(
            workflowId: widget.workflow.id!,
            workflowName: widget.workflow.name,
            triggerType: widget.workflow.triggerType.name,
            status: result.success ? 'success' : 'warning',
            message: result.success
                ? '${widget.workflow.name}: Phone silenced, vibrated, notification shown.'
                : '${widget.workflow.name}: ${result.message}',
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(
                  result.success ? Icons.check_circle : Icons.warning,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    result.success
                        ? '✓ ${widget.workflow.name} activated!'
                        : result.message,
                  ),
                ),
              ],
            ),
            backgroundColor: result.success ? Colors.green : Colors.orange,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'VIEW LOG',
              textColor: Colors.white,
              onPressed: () {
                ref.read(navigationIndexProvider.notifier).state = 2;
              },
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRunning = false);
      }
    }
  }

  IconData _iconForTrigger(WorkflowTriggerType type) {
    switch (type) {
      case WorkflowTriggerType.manual:
        return Icons.touch_app;
      case WorkflowTriggerType.time:
        return Icons.schedule;
      case WorkflowTriggerType.location:
        return Icons.location_on;
      case WorkflowTriggerType.appEvent:
        return Icons.notifications_active;
    }
  }
}
