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
import 'workflow_trigger_type.dart' as _i2;

abstract class Workflow
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = WorkflowTable();

  static const db = WorkflowRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static WorkflowInclude include() {
    return WorkflowInclude._();
  }

  static WorkflowIncludeList includeList({
    _i1.WhereExpressionBuilder<WorkflowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WorkflowTable>? orderByList,
    WorkflowInclude? include,
  }) {
    return WorkflowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Workflow.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Workflow.t),
      include: include,
    );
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

class WorkflowUpdateTable extends _i1.UpdateTable<WorkflowTable> {
  WorkflowUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> ownerId(int value) => _i1.ColumnValue(
    table.ownerId,
    value,
  );

  _i1.ColumnValue<bool, bool> isEnabled(bool value) => _i1.ColumnValue(
    table.isEnabled,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<_i2.WorkflowTriggerType, _i2.WorkflowTriggerType> triggerType(
    _i2.WorkflowTriggerType value,
  ) => _i1.ColumnValue(
    table.triggerType,
    value,
  );

  _i1.ColumnValue<String, String> triggerConfigJson(String value) =>
      _i1.ColumnValue(
        table.triggerConfigJson,
        value,
      );

  _i1.ColumnValue<String, String> actionsJson(String value) => _i1.ColumnValue(
    table.actionsJson,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );

  _i1.ColumnValue<bool, bool> isPublic(bool value) => _i1.ColumnValue(
    table.isPublic,
    value,
  );
}

class WorkflowTable extends _i1.Table<int?> {
  WorkflowTable({super.tableRelation}) : super(tableName: 'workflow') {
    updateTable = WorkflowUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    ownerId = _i1.ColumnInt(
      'ownerId',
      this,
    );
    isEnabled = _i1.ColumnBool(
      'isEnabled',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    triggerType = _i1.ColumnEnum(
      'triggerType',
      this,
      _i1.EnumSerialization.byName,
    );
    triggerConfigJson = _i1.ColumnString(
      'triggerConfigJson',
      this,
    );
    actionsJson = _i1.ColumnString(
      'actionsJson',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
    isPublic = _i1.ColumnBool(
      'isPublic',
      this,
    );
  }

  late final WorkflowUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt ownerId;

  late final _i1.ColumnBool isEnabled;

  late final _i1.ColumnString description;

  late final _i1.ColumnEnum<_i2.WorkflowTriggerType> triggerType;

  late final _i1.ColumnString triggerConfigJson;

  late final _i1.ColumnString actionsJson;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnBool isPublic;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    ownerId,
    isEnabled,
    description,
    triggerType,
    triggerConfigJson,
    actionsJson,
    createdAt,
    updatedAt,
    isPublic,
  ];
}

class WorkflowInclude extends _i1.IncludeObject {
  WorkflowInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Workflow.t;
}

class WorkflowIncludeList extends _i1.IncludeList {
  WorkflowIncludeList._({
    _i1.WhereExpressionBuilder<WorkflowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Workflow.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Workflow.t;
}

class WorkflowRepository {
  const WorkflowRepository._();

  /// Returns a list of [Workflow]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Workflow>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WorkflowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WorkflowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Workflow>(
      where: where?.call(Workflow.t),
      orderBy: orderBy?.call(Workflow.t),
      orderByList: orderByList?.call(Workflow.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Workflow] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Workflow?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WorkflowTable>? where,
    int? offset,
    _i1.OrderByBuilder<WorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WorkflowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Workflow>(
      where: where?.call(Workflow.t),
      orderBy: orderBy?.call(Workflow.t),
      orderByList: orderByList?.call(Workflow.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Workflow] by its [id] or null if no such row exists.
  Future<Workflow?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Workflow>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Workflow]s in the list and returns the inserted rows.
  ///
  /// The returned [Workflow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Workflow>> insert(
    _i1.Session session,
    List<Workflow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Workflow>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Workflow] and returns the inserted row.
  ///
  /// The returned [Workflow] will have its `id` field set.
  Future<Workflow> insertRow(
    _i1.Session session,
    Workflow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Workflow>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Workflow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Workflow>> update(
    _i1.Session session,
    List<Workflow> rows, {
    _i1.ColumnSelections<WorkflowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Workflow>(
      rows,
      columns: columns?.call(Workflow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Workflow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Workflow> updateRow(
    _i1.Session session,
    Workflow row, {
    _i1.ColumnSelections<WorkflowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Workflow>(
      row,
      columns: columns?.call(Workflow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Workflow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Workflow?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<WorkflowUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Workflow>(
      id,
      columnValues: columnValues(Workflow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Workflow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Workflow>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<WorkflowUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<WorkflowTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WorkflowTable>? orderBy,
    _i1.OrderByListBuilder<WorkflowTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Workflow>(
      columnValues: columnValues(Workflow.t.updateTable),
      where: where(Workflow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Workflow.t),
      orderByList: orderByList?.call(Workflow.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Workflow]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Workflow>> delete(
    _i1.Session session,
    List<Workflow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Workflow>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Workflow].
  Future<Workflow> deleteRow(
    _i1.Session session,
    Workflow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Workflow>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Workflow>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<WorkflowTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Workflow>(
      where: where(Workflow.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WorkflowTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Workflow>(
      where: where?.call(Workflow.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
