import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Serverpod client and session manager instance.
class ServerpodInstance {
  final Client client;
  final SessionManager sessionManager;

  ServerpodInstance(this.client, this.sessionManager);
}

/// Provider for initialization state (for splash screen gate).
final serverpodInitProvider = FutureProvider<ServerpodInstance>((ref) async {
  final client = Client(
    'http://localhost:8080/',
    authenticationKeyManager: FlutterAuthenticationKeyManager(),
  )..connectivityMonitor = FlutterConnectivityMonitor();

  final sessionManager = SessionManager(caller: client.modules.auth);

  await sessionManager.initialize();

  return ServerpodInstance(client, sessionManager);
});

/// Synchronous provider that throws if not initialized.
final serverpodProvider = Provider<ServerpodInstance>((ref) {
  final asyncValue = ref.watch(serverpodInitProvider);
  return asyncValue.maybeWhen(
    data: (instance) => instance,
    orElse: () => throw StateError('Serverpod not initialized.'),
  );
});

/// Auth state provider - tracks if user is signed in.
final authStateProvider = StreamProvider<bool>((ref) async* {
  final asyncServerpod = ref.watch(serverpodInitProvider);

  await for (final _ in Stream.periodic(const Duration(milliseconds: 500))) {
    if (asyncServerpod.hasValue) {
      final sessionManager = asyncServerpod.value!.sessionManager;
      yield sessionManager.isSignedIn;
    }
  }
});
