import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/simulator/presentation/simulator_screen.dart';
import '../../features/monitor/presentation/monitor_screen.dart';

/// Navigation index provider for the bottom nav bar
final navigationIndexProvider = StateProvider<int>((ref) => 0);

/// Root shell widget with persistent bottom navigation.
///
/// This solves the navigation problems:
/// 1. IndexedStack keeps all screens alive (no rebuild)
/// 2. BottomNavigationBar persists across screen changes
/// 3. Android back button handled properly via PopScope
/// 4. Clean tab-based navigation judges expect
class RootShell extends ConsumerWidget {
  final Widget child;

  const RootShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);

    return PopScope(
      // Handle Android back button
      canPop: currentIndex == 0, // Only pop if on Dashboard
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // Go back to Dashboard instead of exiting
          ref.read(navigationIndexProvider.notifier).state = 0;
          context.go('/dashboard');
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: currentIndex,
          children: const [
            DashboardScreen(),
            SimulatorScreen(),
            MonitorScreen(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            ref.read(navigationIndexProvider.notifier).state = index;
            switch (index) {
              case 0:
                context.go('/dashboard');
                break;
              case 1:
                context.go('/simulator');
                break;
              case 2:
                context.go('/monitor');
                break;
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Automations',
            ),
            NavigationDestination(
              icon: Icon(Icons.bolt_outlined),
              selectedIcon: Icon(Icons.bolt),
              label: 'Activate',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
