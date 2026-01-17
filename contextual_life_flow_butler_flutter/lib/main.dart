import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'src/features/auth/presentation/sign_in_screen.dart';
import 'src/features/builder/presentation/workflow_builder_screen.dart';
import 'src/shared/providers/serverpod_provider.dart';
import 'src/shared/widgets/root_shell.dart';
import 'src/shared/widgets/permission_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/permissions',
      builder: (context, state) => const PermissionScreen(),
    ),
    // Main app shell with bottom navigation
    ShellRoute(
      builder: (context, state, child) => RootShell(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: _DashboardTab(),
          ),
        ),
        GoRoute(
          path: '/simulator',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: _SimulatorTab(),
          ),
        ),
        GoRoute(
          path: '/monitor',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: _MonitorTab(),
          ),
        ),
      ],
    ),
    // Builder is pushed on top (modal)
    GoRoute(
      path: '/builder',
      builder: (context, state) => const WorkflowBuilderScreen(),
    ),
  ],
);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final serverpodAsync = ref.watch(serverpodInitProvider);

    return MaterialApp.router(
      title: 'LifeFlow Butler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      routerConfig: _router,
      builder: (context, child) {
        return serverpodAsync.when(
          data: (_) => child!,
          loading: () => const _SplashScreen(),
          error: (err, stack) => _ErrorScreen(error: err.toString()),
        );
      },
    );
  }
}

// Placeholder widgets for ShellRoute
class _DashboardTab extends StatelessWidget {
  const _DashboardTab();
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _SimulatorTab extends StatelessWidget {
  const _SimulatorTab();
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _MonitorTab extends StatelessWidget {
  const _MonitorTab();
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.smart_toy,
                size: 64,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text('Initializing...', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  final String error;
  const _ErrorScreen({required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Initialization Failed',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(error, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
