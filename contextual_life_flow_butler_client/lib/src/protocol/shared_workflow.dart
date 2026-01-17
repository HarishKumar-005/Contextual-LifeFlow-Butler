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

abstract class SharedWorkflow implements _i1.SerializableModel {
  SharedWorkflow._({
    this.id,
    required this.originalWorkflowId,
    required this.sharedByUserId,
    required this.sharedWithUserId,
    required this.permission,
  });

  factory SharedWorkflow({
    int? id,
    required int originalWorkflowId,
    required int sharedByUserId,
    required int sharedWithUserId,
    required String permission,
  }) = _SharedWorkflowImpl;

  factory SharedWorkflow.fromJson(Map<String, dynamic> jsonSerialization) {
    return SharedWorkflow(
      id: jsonSerialization['id'] as int?,
      originalWorkflowId: jsonSerialization['originalWorkflowId'] as int,
      sharedByUserId: jsonSerialization['sharedByUserId'] as int,
      sharedWithUserId: jsonSerialization['sharedWithUserId'] as int,
      permission: jsonSerialization['permission'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int originalWorkflowId;

  int sharedByUserId;

  int sharedWithUserId;

  String permission;

  /// Returns a shallow copy of this [SharedWorkflow]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SharedWorkflow copyWith({
    int? id,
    int? originalWorkflowId,
    int? sharedByUserId,
    int? sharedWithUserId,
    String? permission,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SharedWorkflow',
      if (id != null) 'id': id,
      'originalWorkflowId': originalWorkflowId,
      'sharedByUserId': sharedByUserId,
      'sharedWithUserId': sharedWithUserId,
      'permission': permission,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SharedWorkflowImpl extends SharedWorkflow {
  _SharedWorkflowImpl({
    int? id,
    required int originalWorkflowId,
    required int sharedByUserId,
    required int sharedWithUserId,
    required String permission,
  }) : super._(
         id: id,
         originalWorkflowId: originalWorkflowId,
         sharedByUserId: sharedByUserId,
         sharedWithUserId: sharedWithUserId,
         permission: permission,
       );

  /// Returns a shallow copy of this [SharedWorkflow]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SharedWorkflow copyWith({
    Object? id = _Undefined,
    int? originalWorkflowId,
    int? sharedByUserId,
    int? sharedWithUserId,
    String? permission,
  }) {
    return SharedWorkflow(
      id: id is int? ? id : this.id,
      originalWorkflowId: originalWorkflowId ?? this.originalWorkflowId,
      sharedByUserId: sharedByUserId ?? this.sharedByUserId,
      sharedWithUserId: sharedWithUserId ?? this.sharedWithUserId,
      permission: permission ?? this.permission,
    );
  }
}
