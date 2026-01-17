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
import 'package:serverpod/serverpod.dart' as _i1;
import '../endpoints/execution_endpoint.dart' as _i2;
import '../endpoints/workflow_endpoint.dart' as _i3;
import 'package:contextual_life_flow_butler_server/src/generated/workflow.dart'
    as _i4;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i5;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'execution': _i2.ExecutionEndpoint()
        ..initialize(
          server,
          'execution',
          null,
        ),
      'workflow': _i3.WorkflowEndpoint()
        ..initialize(
          server,
          'workflow',
          null,
        ),
    };
    connectors['execution'] = _i1.EndpointConnector(
      name: 'execution',
      endpoint: endpoints['execution']!,
      methodConnectors: {
        'runManualTrigger': _i1.MethodConnector(
          name: 'runManualTrigger',
          params: {
            'workflowId': _i1.ParameterDescription(
              name: 'workflowId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['execution'] as _i2.ExecutionEndpoint)
                  .runManualTrigger(
                    session,
                    params['workflowId'],
                  ),
        ),
        'logScheduledExecution': _i1.MethodConnector(
          name: 'logScheduledExecution',
          params: {
            'workflowId': _i1.ParameterDescription(
              name: 'workflowId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'routineName': _i1.ParameterDescription(
              name: 'routineName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'output': _i1.ParameterDescription(
              name: 'output',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['execution'] as _i2.ExecutionEndpoint)
                  .logScheduledExecution(
                    session,
                    workflowId: params['workflowId'],
                    routineName: params['routineName'],
                    status: params['status'],
                    output: params['output'],
                  ),
        ),
        'getRecentLogs': _i1.MethodConnector(
          name: 'getRecentLogs',
          params: {
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['execution'] as _i2.ExecutionEndpoint)
                  .getRecentLogs(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'monitorUpdates': _i1.MethodStreamConnector(
          name: 'monitorUpdates',
          params: {},
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['execution'] as _i2.ExecutionEndpoint)
                  .monitorUpdates(session),
        ),
      },
    );
    connectors['workflow'] = _i1.EndpointConnector(
      name: 'workflow',
      endpoint: endpoints['workflow']!,
      methodConnectors: {
        'createWorkflow': _i1.MethodConnector(
          name: 'createWorkflow',
          params: {
            'workflow': _i1.ParameterDescription(
              name: 'workflow',
              type: _i1.getType<_i4.Workflow>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workflow'] as _i3.WorkflowEndpoint)
                  .createWorkflow(
                    session,
                    params['workflow'],
                  ),
        ),
        'updateWorkflow': _i1.MethodConnector(
          name: 'updateWorkflow',
          params: {
            'workflow': _i1.ParameterDescription(
              name: 'workflow',
              type: _i1.getType<_i4.Workflow>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workflow'] as _i3.WorkflowEndpoint)
                  .updateWorkflow(
                    session,
                    params['workflow'],
                  ),
        ),
        'deleteWorkflow': _i1.MethodConnector(
          name: 'deleteWorkflow',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workflow'] as _i3.WorkflowEndpoint)
                  .deleteWorkflow(
                    session,
                    params['id'],
                  ),
        ),
        'getWorkflows': _i1.MethodConnector(
          name: 'getWorkflows',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workflow'] as _i3.WorkflowEndpoint)
                  .getWorkflows(session),
        ),
      },
    );
    modules['serverpod_auth'] = _i5.Endpoints()..initializeEndpoints(server);
  }
}
