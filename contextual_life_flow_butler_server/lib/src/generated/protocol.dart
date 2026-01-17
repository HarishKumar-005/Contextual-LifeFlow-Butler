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
import 'package:serverpod/protocol.dart' as _i2;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i3;
import 'execution_log.dart' as _i4;
import 'shared_workflow.dart' as _i5;
import 'workflow.dart' as _i6;
import 'workflow_action.dart' as _i7;
import 'workflow_trigger_type.dart' as _i8;
import 'package:contextual_life_flow_butler_server/src/generated/execution_log.dart'
    as _i9;
import 'package:contextual_life_flow_butler_server/src/generated/workflow.dart'
    as _i10;
export 'execution_log.dart';
export 'shared_workflow.dart';
export 'workflow.dart';
export 'workflow_action.dart';
export 'workflow_trigger_type.dart';

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'execution_log',
      dartName: 'ExecutionLog',
      schema: 'public',
      module: 'contextual_life_flow_butler',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'execution_log_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'workflowId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'ownerId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'triggerType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:WorkflowTriggerType',
        ),
        _i2.ColumnDefinition(
          name: 'status',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'output',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'executedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'execution_log_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'shared_workflow',
      dartName: 'SharedWorkflow',
      schema: 'public',
      module: 'contextual_life_flow_butler',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'shared_workflow_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'originalWorkflowId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'sharedByUserId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'sharedWithUserId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'permission',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'shared_workflow_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'workflow',
      dartName: 'Workflow',
      schema: 'public',
      module: 'contextual_life_flow_butler',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'workflow_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'ownerId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'isEnabled',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _i2.ColumnDefinition(
          name: 'description',
          columnType: _i2.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _i2.ColumnDefinition(
          name: 'triggerType',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:WorkflowTriggerType',
        ),
        _i2.ColumnDefinition(
          name: 'triggerConfigJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'actionsJson',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'createdAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'updatedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _i2.ColumnDefinition(
          name: 'isPublic',
          columnType: _i2.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'workflow_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
      ],
      managed: true,
    ),
    ..._i3.Protocol.targetTableDefinitions,
    ..._i2.Protocol.targetTableDefinitions,
  ];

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

    if (t == _i4.ExecutionLog) {
      return _i4.ExecutionLog.fromJson(data) as T;
    }
    if (t == _i5.SharedWorkflow) {
      return _i5.SharedWorkflow.fromJson(data) as T;
    }
    if (t == _i6.Workflow) {
      return _i6.Workflow.fromJson(data) as T;
    }
    if (t == _i7.WorkflowAction) {
      return _i7.WorkflowAction.fromJson(data) as T;
    }
    if (t == _i8.WorkflowTriggerType) {
      return _i8.WorkflowTriggerType.fromJson(data) as T;
    }
    if (t == _i1.getType<_i4.ExecutionLog?>()) {
      return (data != null ? _i4.ExecutionLog.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.SharedWorkflow?>()) {
      return (data != null ? _i5.SharedWorkflow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Workflow?>()) {
      return (data != null ? _i6.Workflow.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.WorkflowAction?>()) {
      return (data != null ? _i7.WorkflowAction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.WorkflowTriggerType?>()) {
      return (data != null ? _i8.WorkflowTriggerType.fromJson(data) : null)
          as T;
    }
    if (t == List<_i9.ExecutionLog>) {
      return (data as List)
              .map((e) => deserialize<_i9.ExecutionLog>(e))
              .toList()
          as T;
    }
    if (t == List<_i10.Workflow>) {
      return (data as List).map((e) => deserialize<_i10.Workflow>(e)).toList()
          as T;
    }
    try {
      return _i3.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i4.ExecutionLog => 'ExecutionLog',
      _i5.SharedWorkflow => 'SharedWorkflow',
      _i6.Workflow => 'Workflow',
      _i7.WorkflowAction => 'WorkflowAction',
      _i8.WorkflowTriggerType => 'WorkflowTriggerType',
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
      case _i4.ExecutionLog():
        return 'ExecutionLog';
      case _i5.SharedWorkflow():
        return 'SharedWorkflow';
      case _i6.Workflow():
        return 'Workflow';
      case _i7.WorkflowAction():
        return 'WorkflowAction';
      case _i8.WorkflowTriggerType():
        return 'WorkflowTriggerType';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
    }
    className = _i3.Protocol().getClassNameForObject(data);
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
      return deserialize<_i4.ExecutionLog>(data['data']);
    }
    if (dataClassName == 'SharedWorkflow') {
      return deserialize<_i5.SharedWorkflow>(data['data']);
    }
    if (dataClassName == 'Workflow') {
      return deserialize<_i6.Workflow>(data['data']);
    }
    if (dataClassName == 'WorkflowAction') {
      return deserialize<_i7.WorkflowAction>(data['data']);
    }
    if (dataClassName == 'WorkflowTriggerType') {
      return deserialize<_i8.WorkflowTriggerType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i3.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i3.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i4.ExecutionLog:
        return _i4.ExecutionLog.t;
      case _i5.SharedWorkflow:
        return _i5.SharedWorkflow.t;
      case _i6.Workflow:
        return _i6.Workflow.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'contextual_life_flow_butler';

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
      return _i3.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
