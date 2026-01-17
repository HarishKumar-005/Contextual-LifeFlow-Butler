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
import 'execution_log.dart' as _i2;
import 'shared_workflow.dart' as _i3;
import 'workflow.dart' as _i4;
import 'workflow_action.dart' as _i5;
import 'workflow_trigger_type.dart' as _i6;
import 'package:contextual_life_flow_butler_client/src/protocol/execution_log.dart'
    as _i7;
import 'package:contextual_life_flow_butler_client/src/protocol/workflow.dart'
    as _i8;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i9;
export 'execution_log.dart';
export 'shared_workflow.dart';
export 'workflow.dart';
export 'workflow_action.dart';
export 'workflow_trigger_type.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.ExecutionLog) {
      return _i2.ExecutionLog.fromJson(data) as T;
    }
    if (t == _i3.SharedWorkflow) {
      return _i3.SharedWorkflow.fromJson(data) as T;
    }
    if (t == _i4.Workflow) {
      return _i4.Workflow.fromJson(data) as T;
    }
    if (t == _i5.WorkflowAction) {
      return _i5.WorkflowAction.fromJson(data) as T;
    }
    if (t == _i6.WorkflowTriggerType) {
      return _i6.WorkflowTriggerType.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.ExecutionLog?>()) {
      return (data != null ? _i2.ExecutionLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.SharedWorkflow?>()) {
      return (data != null ? _i3.SharedWorkflow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Workflow?>()) {
      return (data != null ? _i4.Workflow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.WorkflowAction?>()) {
      return (data != null ? _i5.WorkflowAction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.WorkflowTriggerType?>()) {
      return (data != null ? _i6.WorkflowTriggerType.fromJson(data) : null)
          as T;
    }
    if (t == List<_i7.ExecutionLog>) {
      return (data as List)
              .map((e) => deserialize<_i7.ExecutionLog>(e))
              .toList()
          as T;
    }
    if (t == List<_i8.Workflow>) {
      return (data as List).map((e) => deserialize<_i8.Workflow>(e)).toList()
          as T;
    }
    try {
      return _i9.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.ExecutionLog => 'ExecutionLog',
      _i3.SharedWorkflow => 'SharedWorkflow',
      _i4.Workflow => 'Workflow',
      _i5.WorkflowAction => 'WorkflowAction',
      _i6.WorkflowTriggerType => 'WorkflowTriggerType',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'contextual_life_flow_butler.',
        '',
      );
    }

    switch (data) {
      case _i2.ExecutionLog():
        return 'ExecutionLog';
      case _i3.SharedWorkflow():
        return 'SharedWorkflow';
      case _i4.Workflow():
        return 'Workflow';
      case _i5.WorkflowAction():
        return 'WorkflowAction';
      case _i6.WorkflowTriggerType():
        return 'WorkflowTriggerType';
    }
    className = _i9.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ExecutionLog') {
      return deserialize<_i2.ExecutionLog>(data['data']);
    }
    if (dataClassName == 'SharedWorkflow') {
      return deserialize<_i3.SharedWorkflow>(data['data']);
    }
    if (dataClassName == 'Workflow') {
      return deserialize<_i4.Workflow>(data['data']);
    }
    if (dataClassName == 'WorkflowAction') {
      return deserialize<_i5.WorkflowAction>(data['data']);
    }
    if (dataClassName == 'WorkflowTriggerType') {
      return deserialize<_i6.WorkflowTriggerType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i9.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i9.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
