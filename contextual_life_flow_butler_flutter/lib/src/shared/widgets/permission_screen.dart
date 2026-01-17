import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/automation_service.dart';

/// Multi-step permission onboarding screen.
///
/// Guides users through granting required permissions:
/// 1. Notification permission (Android 13+)
/// 2. Do Not Disturb access
class PermissionScreen extends ConsumerStatefulWidget {
  const PermissionScreen({super.key});

  @override
  ConsumerState<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends ConsumerState<PermissionScreen>
    with WidgetsBindingObserver {
  int _currentStep = 0;
  bool _notificationGranted = false;
  bool _dndGranted = false;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissions();
    }
  }

  Future<void> _checkPermissions() async {
    setState(() => _isChecking = true);

    final status = await AutomationService.checkAllPermissions();

    if (mounted) {
      setState(() {
        _notificationGranted = status.notification;
        _dndGranted = status.dnd;
        _isChecking = false;

        // Auto-advance steps
        if (_notificationGranted && _currentStep == 0) {
          _currentStep = 1;
        }
        if (_dndGranted && _currentStep == 1) {
          _currentStep = 2;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final allGranted = _notificationGranted && _dndGranted;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: allGranted
                              ? Colors.green.shade50
                              : Colors.deepPurple.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          allGranted ? Icons.check_circle : Icons.security,
                          size: 60,
                          color: allGranted ? Colors.green : Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        allGranted ? 'All Set!' : 'Setup Permissions',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        allGranted
                            ? 'You\'re ready to use automation'
                            : 'LifeFlow Butler needs these permissions to automate your device',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Progress indicator
                if (!allGranted) ...[
                  Row(
                    children: [
                      Text(
                        'Step ${_currentStep + 1} of 2',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.deepPurple.shade700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${_notificationGranted ? 1 : 0} + ${_dndGranted ? 1 : 0} granted',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_notificationGranted ? 0.5 : 0) +
                        (_dndGranted ? 0.5 : 0),
                    backgroundColor: Colors.grey.shade200,
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 24),
                ],

                // Permission cards
                _PermissionCard(
                  icon: Icons.notifications,
                  title: 'Notifications',
                  description: 'Receive alerts when routines activate',
                  isGranted: _notificationGranted,
                  isActive: _currentStep == 0 && !_notificationGranted,
                  onGrant: () async {
                    await AutomationService.requestNotificationPermission();
                  },
                ),

                const SizedBox(height: 12),

                _PermissionCard(
                  icon: Icons.do_not_disturb_on,
                  title: 'Do Not Disturb Access',
                  description: 'Control silent mode automatically',
                  isGranted: _dndGranted,
                  isActive: (_currentStep == 1 || _notificationGranted) &&
                      !_dndGranted,
                  onGrant: () async {
                    await AutomationService.requestDndPermission();
                  },
                ),

                const SizedBox(height: 32),

                // Info box
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'These permissions are required for automation to work. '
                          'You can change them later in Settings.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Action buttons
                if (_isChecking)
                  const Center(child: CircularProgressIndicator())
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (allGranted)
                        ElevatedButton.icon(
                          onPressed: () => context.go('/dashboard'),
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('CONTINUE TO APP'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(16),
                          ),
                        )
                      else ...[
                        ElevatedButton(
                          onPressed: _checkPermissions,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(16),
                          ),
                          child: const Text('REFRESH STATUS'),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => context.go('/dashboard'),
                          child: const Text('Skip for now'),
                        ),
                      ],
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isGranted;
  final bool isActive;
  final VoidCallback onGrant;

  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.isActive,
    required this.onGrant,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isGranted
            ? Colors.green.shade50
            : isActive
                ? Colors.white
                : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isGranted
              ? Colors.green.shade300
              : isActive
                  ? Colors.deepPurple.shade200
                  : Colors.grey.shade200,
          width: isActive ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isGranted ? Colors.green : Colors.deepPurple.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isGranted ? Icons.check : icon,
              color: isGranted ? Colors.white : Colors.deepPurple,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          if (isGranted)
            const Icon(Icons.check_circle, color: Colors.green)
          else if (isActive)
            ElevatedButton(
              onPressed: onGrant,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('GRANT'),
            )
          else
            Icon(Icons.circle_outlined, color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
