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

abstract class Workflow implements _i1.SerializableModel {
  Workflow._({
    this.id,
    required this.name,
    required this.ownerId,
    required this.isEnabled,
    this.description,
    required this.triggerType,
    required this.triggerConfigJson,
    required this.actionsJson,
    required this.createdAt,
    required this.updatedAt,
    required this.isPublic,
  });

  factory Workflow({
    int? id,
    required String name,
    required int ownerId,
    required bool isEnabled,
    String? description,
    required _i2.WorkflowTriggerType triggerType,
    required String triggerConfigJson,
    required String actionsJson,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isPublic,
  }) = _WorkflowImpl;

  factory Workflow.fromJson(Map<String, dynamic> jsonSerialization) {
    return Workflow(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      ownerId: jsonSerialization['ownerId'] as int,
      isEnabled: jsonSerialization['isEnabled'] as bool,
      description: jsonSerialization['description'] as String?,
      triggerType: _i2.WorkflowTriggerType.fromJson(
        (jsonSerialization['triggerType'] as String),
      ),
      triggerConfigJson: jsonSerialization['triggerConfigJson'] as String,
      actionsJson: jsonSerialization['actionsJson'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      isPublic: jsonSerialization['isPublic'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int ownerId;

  bool isEnabled;

  String? description;

  _i2.WorkflowTriggerType triggerType;

  String triggerConfigJson;

  String actionsJson;

  DateTime createdAt;

  DateTime updatedAt;

  bool isPublic;

  /// Returns a shallow copy of this [Workflow]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Workflow copyWith({
    int? id,
    String? name,
    int? ownerId,
    bool? isEnabled,
    String? description,
    _i2.WorkflowTriggerType? triggerType,
    String? triggerConfigJson,
    String? actionsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPublic,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Workflow',
      if (id != null) 'id': id,
      'name': name,
      'ownerId': ownerId,
      'isEnabled': isEnabled,
      if (description != null) 'description': description,
      'triggerType': triggerType.toJson(),
      'triggerConfigJson': triggerConfigJson,
      'actionsJson': actionsJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'isPublic': isPublic,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkflowImpl extends Workflow {
  _WorkflowImpl({
    int? id,
    required String name,
    required int ownerId,
    required bool isEnabled,
    String? description,
    required _i2.WorkflowTriggerType triggerType,
    required String triggerConfigJson,
    required String actionsJson,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isPublic,
  }) : super._(
         id: id,
         name: name,
         ownerId: ownerId,
         isEnabled: isEnabled,
         description: description,
         triggerType: triggerType,
         triggerConfigJson: triggerConfigJson,
         actionsJson: actionsJson,
         createdAt: createdAt,
         updatedAt: updatedAt,
         isPublic: isPublic,
       );

  /// Returns a shallow copy of this [Workflow]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Workflow copyWith({
    Object? id = _Undefined,
    String? name,
    int? ownerId,
    bool? isEnabled,
    Object? description = _Undefined,
    _i2.WorkflowTriggerType? triggerType,
    String? triggerConfigJson,
    String? actionsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPublic,
  }) {
    return Workflow(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      ownerId: ownerId ?? this.ownerId,
      isEnabled: isEnabled ?? this.isEnabled,
      description: description is String? ? description : this.description,
      triggerType: triggerType ?? this.triggerType,
      triggerConfigJson: triggerConfigJson ?? this.triggerConfigJson,
      actionsJson: actionsJson ?? this.actionsJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPublic: isPublic ?? this.isPublic,
    );
  }
}
