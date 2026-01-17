/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:contextual_life_flow_butler_client/src/protocol/execution_log.dart'
    as _i3;
import 'package:contextual_life_flow_butler_client/src/protocol/workflow.dart'
    as _i4;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i5;
import 'protocol.dart' as _i6;

/// Handles workflow execution and real-time log streaming.
/// {@category Endpoint}
class EndpointExecution extends _i1.EndpointRef {
  EndpointExecution(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'execution';

  /// Manually triggers a workflow execution.
  /// Creates an execution log entry and simulates completion.
  _i2.Future<void> runManualTrigger(int workflowId) =>
      caller.callServerEndpoint<void>(
        'execution',
        'runManualTrigger',
        {'workflowId': workflowId},
      );

  /// Creates an execution log entry from a scheduled trigger (called from Android native).
  /// This endpoint is called by the BroadcastReceiver when alarms fire.
  /// Does NOT require login since it uses API key authentication.
  _i2.Future<int> logScheduledExecution({
    required int workflowId,
    required String routineName,
    required String status,
    required String output,
  }) => caller.callServerEndpoint<int>(
    'execution',
    'logScheduledExecution',
    {
      'workflowId': workflowId,
      'routineName': routineName,
      'status': status,
      'output': output,
    },
  );

  /// Fetches recent execution logs for the authenticated user.
  /// Called when Flutter app resumes to sync scheduled trigger logs.
  _i2.Future<List<_i3.ExecutionLog>> getRecentLogs({required int limit}) =>
      caller.callServerEndpoint<List<_i3.ExecutionLog>>(
        'execution',
        'getRecentLogs',
        {'limit': limit},
      );

  /// Streams execution log updates for the authenticated user.
  _i2.Stream<_i3.ExecutionLog> monitorUpdates() =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<_i3.ExecutionLog>,
        _i3.ExecutionLog
      >(
        'execution',
        'monitorUpdates',
        {},
        {},
      );
}

/// Handles all workflow CRUD operations.
/// Requires authentication for all methods.
/// {@category Endpoint}
class EndpointWorkflow extends _i1.EndpointRef {
  EndpointWorkflow(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workflow';

  /// Creates a new workflow for the authenticated user.
  /// Returns the ID of the created workflow.
  _i2.Future<int> createWorkflow(_i4.Workflow workflow) =>
      caller.callServerEndpoint<int>(
        'workflow',
        'createWorkflow',
        {'workflow': workflow},
      );

  /// Updates an existing workflow owned by the authenticated user.
  _i2.Future<bool> updateWorkflow(_i4.Workflow workflow) =>
      caller.callServerEndpoint<bool>(
        'workflow',
        'updateWorkflow',
        {'workflow': workflow},
      );

  /// Deletes a workflow owned by the authenticated user.
  _i2.Future<bool> deleteWorkflow(int id) => caller.callServerEndpoint<bool>(
    'workflow',
    'deleteWorkflow',
    {'id': id},
  );

  /// Returns all workflows owned by the authenticated user.
  _i2.Future<List<_i4.Workflow>> getWorkflows() =>
      caller.callServerEndpoint<List<_i4.Workflow>>(
        'workflow',
        'getWorkflows',
        {},
      );
}

class Modules {
  Modules(Client client) {
    auth = _i5.Caller(client);
  }

  late final _i5.Caller auth;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i6.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    execution = EndpointExecution(this);
    workflow = EndpointWorkflow(this);
    modules = Modules(this);
  }

  late final EndpointExecution execution;

  late final EndpointWorkflow workflow;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'execution': execution,
    'workflow': workflow,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
  };
}
