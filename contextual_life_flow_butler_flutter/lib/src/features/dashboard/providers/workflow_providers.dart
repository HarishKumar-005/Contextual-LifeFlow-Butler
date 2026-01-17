import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:contextual_life_flow_butler_client/contextual_life_flow_butler_client.dart';
import '../../../shared/providers/serverpod_provider.dart';

/// Provider for the list of workflows
final workflowListProvider = FutureProvider<List<Workflow>>((ref) async {
  final serverpod = ref.watch(serverpodProvider);
  return await serverpod.client.workflow.getWorkflows();
});

/// Controller for workflow CRUD operations
class WorkflowController extends StateNotifier<AsyncValue<void>> {
  final Ref ref;

  WorkflowController(this.ref) : super(const AsyncValue.data(null));

  Future<void> createWorkflow({
    required String name,
    required WorkflowTriggerType triggerType,
    required String triggerConfigJson,
    required String actionsJson,
    String? description,
  }) async {
    final serverpod = ref.read(serverpodProvider);
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final workflow = Workflow(
        name: name,
        ownerId: 0, // Server overrides this
        isEnabled: true,
        description: description,
        triggerType: triggerType,
        triggerConfigJson: triggerConfigJson,
        actionsJson: actionsJson,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isPublic: false,
      );

      await serverpod.client.workflow.createWorkflow(workflow);
      ref.invalidate(workflowListProvider);
    });
  }
}

final workflowControllerProvider =
    StateNotifierProvider<WorkflowController, AsyncValue<void>>((ref) {
  return WorkflowController(ref);
});
