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

abstract class WorkflowAction
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  WorkflowAction._({
    required this.type,
    required this.config,
    this.delaySeconds,
  });

  factory WorkflowAction({
    required String type,
    required String config,
    int? delaySeconds,
  }) = _WorkflowActionImpl;

  factory WorkflowAction.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkflowAction(
      type: jsonSerialization['type'] as String,
      config: jsonSerialization['config'] as String,
      delaySeconds: jsonSerialization['delaySeconds'] as int?,
    );
  }

  String type;

  String config;

  int? delaySeconds;

  /// Returns a shallow copy of this [WorkflowAction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  WorkflowAction copyWith({
    String? type,
    String? config,
    int? delaySeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkflowAction',
      'type': type,
      'config': config,
      if (delaySeconds != null) 'delaySeconds': delaySeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkflowAction',
      'type': type,
      'config': config,
      if (delaySeconds != null) 'delaySeconds': delaySeconds,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkflowActionImpl extends WorkflowAction {
  _WorkflowActionImpl({
    required String type,
    required String config,
    int? delaySeconds,
  }) : super._(
         type: type,
         config: config,
         delaySeconds: delaySeconds,
       );

  /// Returns a shallow copy of this [WorkflowAction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  WorkflowAction copyWith({
    String? type,
    String? config,
    Object? delaySeconds = _Undefined,
  }) {
    return WorkflowAction(
      type: type ?? this.type,
      config: config ?? this.config,
      delaySeconds: delaySeconds is int? ? delaySeconds : this.delaySeconds,
    );
  }
}
