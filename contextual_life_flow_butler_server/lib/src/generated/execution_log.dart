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

abstract class ExecutionLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ExecutionLogTable();

  static const db = ExecutionLogRepository._();

  @override
  int? id;

  int workflowId;

  int ownerId;

  _i2.WorkflowTriggerType triggerType;

  String status;

  String output;

  DateTime executedAt;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static ExecutionLogInclude include() {
    return ExecutionLogInclude._();
  }

  static ExecutionLogIncludeList includeList({
    _i1.WhereExpressionBuilder<ExecutionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExecutionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExecutionLogTable>? orderByList,
    ExecutionLogInclude? include,
  }) {
    return ExecutionLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExecutionLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ExecutionLog.t),
      include: include,
    );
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

class ExecutionLogUpdateTable extends _i1.UpdateTable<ExecutionLogTable> {
  ExecutionLogUpdateTable(super.table);

  _i1.ColumnValue<int, int> workflowId(int value) => _i1.ColumnValue(
    table.workflowId,
    value,
  );

  _i1.ColumnValue<int, int> ownerId(int value) => _i1.ColumnValue(
    table.ownerId,
    value,
  );

  _i1.ColumnValue<_i2.WorkflowTriggerType, _i2.WorkflowTriggerType> triggerType(
    _i2.WorkflowTriggerType value,
  ) => _i1.ColumnValue(
    table.triggerType,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<String, String> output(String value) => _i1.ColumnValue(
    table.output,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> executedAt(DateTime value) =>
      _i1.ColumnValue(
        table.executedAt,
        value,
      );
}

class ExecutionLogTable extends _i1.Table<int?> {
  ExecutionLogTable({super.tableRelation}) : super(tableName: 'execution_log') {
    updateTable = ExecutionLogUpdateTable(this);
    workflowId = _i1.ColumnInt(
      'workflowId',
      this,
    );
    ownerId = _i1.ColumnInt(
      'ownerId',
      this,
    );
    triggerType = _i1.ColumnEnum(
      'triggerType',
      this,
      _i1.EnumSerialization.byName,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    output = _i1.ColumnString(
      'output',
      this,
    );
    executedAt = _i1.ColumnDateTime(
      'executedAt',
      this,
    );
  }

  late final ExecutionLogUpdateTable updateTable;

  late final _i1.ColumnInt workflowId;

  late final _i1.ColumnInt ownerId;

  late final _i1.ColumnEnum<_i2.WorkflowTriggerType> triggerType;

  late final _i1.ColumnString status;

  late final _i1.ColumnString output;

  late final _i1.ColumnDateTime executedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    workflowId,
    ownerId,
    triggerType,
    status,
    output,
    executedAt,
  ];
}

class ExecutionLogInclude extends _i1.IncludeObject {
  ExecutionLogInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ExecutionLog.t;
}

class ExecutionLogIncludeList extends _i1.IncludeList {
  ExecutionLogIncludeList._({
    _i1.WhereExpressionBuilder<ExecutionLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExecutionLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ExecutionLog.t;
}

class ExecutionLogRepository {
  const ExecutionLogRepository._();

  /// Returns a list of [ExecutionLog]s matching the given query parameters.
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
  Future<List<ExecutionLog>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExecutionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExecutionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExecutionLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ExecutionLog>(
      where: where?.call(ExecutionLog.t),
      orderBy: orderBy?.call(ExecutionLog.t),
      orderByList: orderByList?.call(ExecutionLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ExecutionLog] matching the given query parameters.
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
  Future<ExecutionLog?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExecutionLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<ExecutionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExecutionLogTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ExecutionLog>(
      where: where?.call(ExecutionLog.t),
      orderBy: orderBy?.call(ExecutionLog.t),
      orderByList: orderByList?.call(ExecutionLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ExecutionLog] by its [id] or null if no such row exists.
  Future<ExecutionLog?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ExecutionLog>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ExecutionLog]s in the list and returns the inserted rows.
  ///
  /// The returned [ExecutionLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ExecutionLog>> insert(
    _i1.Session session,
    List<ExecutionLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ExecutionLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ExecutionLog] and returns the inserted row.
  ///
  /// The returned [ExecutionLog] will have its `id` field set.
  Future<ExecutionLog> insertRow(
    _i1.Session session,
    ExecutionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExecutionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ExecutionLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ExecutionLog>> update(
    _i1.Session session,
    List<ExecutionLog> rows, {
    _i1.ColumnSelections<ExecutionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ExecutionLog>(
      rows,
      columns: columns?.call(ExecutionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExecutionLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExecutionLog> updateRow(
    _i1.Session session,
    ExecutionLog row, {
    _i1.ColumnSelections<ExecutionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExecutionLog>(
      row,
      columns: columns?.call(ExecutionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExecutionLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExecutionLog?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ExecutionLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ExecutionLog>(
      id,
      columnValues: columnValues(ExecutionLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExecutionLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ExecutionLog>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ExecutionLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ExecutionLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExecutionLogTable>? orderBy,
    _i1.OrderByListBuilder<ExecutionLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ExecutionLog>(
      columnValues: columnValues(ExecutionLog.t.updateTable),
      where: where(ExecutionLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExecutionLog.t),
      orderByList: orderByList?.call(ExecutionLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ExecutionLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ExecutionLog>> delete(
    _i1.Session session,
    List<ExecutionLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ExecutionLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ExecutionLog].
  Future<ExecutionLog> deleteRow(
    _i1.Session session,
    ExecutionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExecutionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ExecutionLog>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ExecutionLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ExecutionLog>(
      where: where(ExecutionLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExecutionLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ExecutionLog>(
      where: where?.call(ExecutionLog.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
