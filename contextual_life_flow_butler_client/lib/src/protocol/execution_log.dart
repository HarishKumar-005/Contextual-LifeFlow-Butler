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
import 'workflow_trigger_type.dart' as _i2;

abstract class ExecutionLog implements _i1.SerializableModel {
  ExecutionLog._({
    this.id,
    required this.workflowId,
    required this.ownerId,
    required this.triggerType,
    required this.status,
    required this.output,
    required this.executedAt,
  });

  factory ExecutionLog({
    int? id,
    required int workflowId,
    required int ownerId,
    required _i2.WorkflowTriggerType triggerType,
    required String status,
    required String output,
    required DateTime executedAt,
  }) = _ExecutionLogImpl;

  factory ExecutionLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExecutionLog(
      id: jsonSerialization['id'] as int?,
      workflowId: jsonSerialization['workflowId'] as int,
      ownerId: jsonSerialization['ownerId'] as int,
      triggerType: _i2.WorkflowTriggerType.fromJson(
        (jsonSerialization['triggerType'] as String),
      ),
      status: jsonSerialization['status'] as String,
      output: jsonSerialization['output'] as String,
      executedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['executedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int workflowId;

  int ownerId;

  _i2.WorkflowTriggerType triggerType;

  String status;

  String output;

  DateTime executedAt;

  /// Returns a shallow copy of this [ExecutionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ExecutionLog copyWith({
    int? id,
    int? workflowId,
    int? ownerId,
    _i2.WorkflowTriggerType? triggerType,
    String? status,
    String? output,
    DateTime? executedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExecutionLog',
      if (id != null) 'id': id,
      'workflowId': workflowId,
      'ownerId': ownerId,
      'triggerType': triggerType.toJson(),
      'status': status,
      'output': output,
      'executedAt': executedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExecutionLogImpl extends ExecutionLog {
  _ExecutionLogImpl({
    int? id,
    required int workflowId,
    required int ownerId,
    required _i2.WorkflowTriggerType triggerType,
    required String status,
    required String output,
    required DateTime executedAt,
  }) : super._(
         id: id,
         workflowId: workflowId,
         ownerId: ownerId,
         triggerType: triggerType,
         status: status,
         output: output,
         executedAt: executedAt,
       );

  /// Returns a shallow copy of this [ExecutionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ExecutionLog copyWith({
    Object? id = _Undefined,
    int? workflowId,
    int? ownerId,
    _i2.WorkflowTriggerType? triggerType,
    String? status,
    String? output,
    DateTime? executedAt,
  }) {
    return ExecutionLog(
      id: id is int? ? id : this.id,
      workflowId: workflowId ?? this.workflowId,
      ownerId: ownerId ?? this.ownerId,
      triggerType: triggerType ?? this.triggerType,
      status: status ?? this.status,
      output: output ?? this.output,
      executedAt: executedAt ?? this.executedAt,
    );
  }
}
