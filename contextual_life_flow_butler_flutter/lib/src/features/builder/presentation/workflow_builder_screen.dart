import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';
import '../../dashboard/providers/workflow_providers.dart';
import '../../../shared/services/automation_service.dart';

class WorkflowBuilderScreen extends ConsumerStatefulWidget {
  const WorkflowBuilderScreen({super.key});

  @override
  ConsumerState<WorkflowBuilderScreen> createState() =>
      _WorkflowBuilderScreenState();
}

class _WorkflowBuilderScreenState extends ConsumerState<WorkflowBuilderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _whyCtrl = TextEditingController();
  WorkflowTriggerType _triggerType = WorkflowTriggerType.manual;
  TimeOfDay _scheduledTime = const TimeOfDay(hour: 9, minute: 0);
  bool _isSaving = false;
  bool _hasPermissions = false;
  String? _selectedSituation;

  final _situations = [
    'Arriving at work',
    'Morning focus time',
    'Class or meeting starts',
    'Driving',
    'Night routine',
    'Custom...',
  ];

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
  void dispose() {
    _nameCtrl.dispose();
    _whyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Life Situation'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Permission warning
            if (!_hasPermissions) _buildPermissionWarning(),

            // Section 1: What situation
            _buildSectionHeader(
              number: '1',
              title: 'What situation is this for?',
              subtitle: 'Define the life moment when this automation triggers',
            ),
            const SizedBox(height: 12),

            // Situation chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _situations.map((situation) {
                final isSelected = _selectedSituation == situation;
                return ChoiceChip(
                  label: Text(situation),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedSituation = selected ? situation : null;
                      if (situation != 'Custom...' && selected) {
                        _nameCtrl.text = situation;
                      }
                    });
                  },
                  selectedColor: Colors.deepPurple.shade100,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.deepPurple : Colors.black87,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Custom name field (shows when Custom... selected or always visible)
            TextFormField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: 'Situation name',
                hintText: 'e.g., Team standup, Gym time',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.edit),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Give this situation a name';
                }
                return null;
              },
            ),

            const SizedBox(height: 32),

            // Section 2: When does this happen
            _buildSectionHeader(
              number: '2',
              title: 'When does this situation happen?',
              subtitle: 'Choose how automation should be triggered',
            ),
            const SizedBox(height: 12),

            _TriggerOption(
              icon: Icons.schedule,
              title: 'At a specific time',
              description: 'Every day at a scheduled time',
              isSelected: _triggerType == WorkflowTriggerType.time,
              onTap: () =>
                  setState(() => _triggerType = WorkflowTriggerType.time),
            ),
            const SizedBox(height: 8),
            _TriggerOption(
              icon: Icons.touch_app,
              title: 'When I activate it',
              description: 'Manually trigger from the app',
              isSelected: _triggerType == WorkflowTriggerType.manual,
              onTap: () =>
                  setState(() => _triggerType = WorkflowTriggerType.manual),
            ),

            // Time picker
            if (_triggerType == WorkflowTriggerType.time) ...[
              const SizedBox(height: 16),
              _buildTimePicker(),
            ],

            const SizedBox(height: 32),

            // Section 3: Why this matters (optional)
            _buildSectionHeader(
              number: '3',
              title: 'Why does this matter to you?',
              subtitle: 'Optional — helps you remember the purpose',
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _whyCtrl,
              decoration: InputDecoration(
                hintText: 'e.g., So my phone doesn\'t interrupt meetings',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lightbulb_outline),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              maxLines: 2,
            ),

            const SizedBox(height: 32),

            // What will happen preview
            _buildPreviewSection(),

            const SizedBox(height: 32),

            // Save button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'CREATE AUTOMATION',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionWarning() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber, color: Colors.orange),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Some permissions are missing for full automation.',
              style: TextStyle(fontSize: 13),
            ),
          ),
          TextButton(
            onPressed: () => context.go('/permissions'),
            child: const Text('FIX'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required String number,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimePicker() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: _pickTime,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.access_time, color: Colors.deepPurple),
            const SizedBox(width: 12),
            Text(
              _scheduledTime.format(context),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'TAP TO CHANGE',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.preview, color: Colors.green.shade700),
              const SizedBox(width: 8),
              Text(
                'What will happen',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _PreviewItem(
              icon: Icons.volume_off, text: 'Phone switches to vibrate'),
          const SizedBox(height: 8),
          _PreviewItem(
              icon: Icons.vibration, text: 'Device vibrates once to confirm'),
          const SizedBox(height: 8),
          _PreviewItem(
              icon: Icons.notifications,
              text: 'Confirmation notification appears'),
        ],
      ),
    );
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _scheduledTime,
    );
    if (picked != null && mounted) {
      setState(() => _scheduledTime = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      await ref.read(workflowControllerProvider.notifier).createWorkflow(
            name: _nameCtrl.text.trim(),
            description:
                _whyCtrl.text.trim().isNotEmpty ? _whyCtrl.text.trim() : null,
            triggerType: _triggerType,
            triggerConfigJson: _triggerType == WorkflowTriggerType.time
                ? '{"hour": ${_scheduledTime.hour}, "minute": ${_scheduledTime.minute}}'
                : '{}',
            actionsJson:
                '[{"type": "silent"}, {"type": "vibrate"}, {"type": "notify"}]',
          );

      if (_triggerType == WorkflowTriggerType.time) {
        await AutomationService.scheduleRoutine(
          routineId: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          routineName: _nameCtrl.text.trim(),
          hour: _scheduledTime.hour,
          minute: _scheduledTime.minute,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _triggerType == WorkflowTriggerType.time
                        ? '"${_nameCtrl.text}" will run every day at ${_scheduledTime.format(context)}'
                        : '"${_nameCtrl.text}" created!',
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        context.pop();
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
        setState(() => _isSaving = false);
      }
    }
  }
}

class _TriggerOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _TriggerOption({
    required this.icon,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple.shade50 : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.deepPurple : Colors.grey),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.deepPurple : Colors.black87,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isSelected ? Colors.deepPurple : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _PreviewItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.green.shade600),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
