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

abstract class SharedWorkflow
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = SharedWorkflowTable();

  static const db = SharedWorkflowRepository._();

  @override
  int? id;

  int originalWorkflowId;

  int sharedByUserId;

  int sharedWithUserId;

  String permission;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SharedWorkflow',
      if (id != null) 'id': id,
      'originalWorkflowId': originalWorkflowId,
      'sharedByUserId': sharedByUserId,
      'sharedWithUserId': sharedWithUserId,
      'permission': permission,
    };
  }

  static SharedWorkflowInclude include() {
    return SharedWorkflowInclude._();
  }

  static SharedWorkflowIncludeList includeList({
    _i1.WhereExpressionBuilder<SharedWorkflowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SharedWorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SharedWorkflowTable>? orderByList,
    SharedWorkflowInclude? include,
  }) {
    return SharedWorkflowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SharedWorkflow.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SharedWorkflow.t),
      include: include,
    );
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

class SharedWorkflowUpdateTable extends _i1.UpdateTable<SharedWorkflowTable> {
  SharedWorkflowUpdateTable(super.table);

  _i1.ColumnValue<int, int> originalWorkflowId(int value) => _i1.ColumnValue(
    table.originalWorkflowId,
    value,
  );

  _i1.ColumnValue<int, int> sharedByUserId(int value) => _i1.ColumnValue(
    table.sharedByUserId,
    value,
  );

  _i1.ColumnValue<int, int> sharedWithUserId(int value) => _i1.ColumnValue(
    table.sharedWithUserId,
    value,
  );

  _i1.ColumnValue<String, String> permission(String value) => _i1.ColumnValue(
    table.permission,
    value,
  );
}

class SharedWorkflowTable extends _i1.Table<int?> {
  SharedWorkflowTable({super.tableRelation})
    : super(tableName: 'shared_workflow') {
    updateTable = SharedWorkflowUpdateTable(this);
    originalWorkflowId = _i1.ColumnInt(
      'originalWorkflowId',
      this,
    );
    sharedByUserId = _i1.ColumnInt(
      'sharedByUserId',
      this,
    );
    sharedWithUserId = _i1.ColumnInt(
      'sharedWithUserId',
      this,
    );
    permission = _i1.ColumnString(
      'permission',
      this,
    );
  }

  late final SharedWorkflowUpdateTable updateTable;

  late final _i1.ColumnInt originalWorkflowId;

  late final _i1.ColumnInt sharedByUserId;

  late final _i1.ColumnInt sharedWithUserId;

  late final _i1.ColumnString permission;

  @override
  List<_i1.Column> get columns => [
    id,
    originalWorkflowId,
    sharedByUserId,
    sharedWithUserId,
    permission,
  ];
}

class SharedWorkflowInclude extends _i1.IncludeObject {
  SharedWorkflowInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SharedWorkflow.t;
}

class SharedWorkflowIncludeList extends _i1.IncludeList {
  SharedWorkflowIncludeList._({
    _i1.WhereExpressionBuilder<SharedWorkflowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SharedWorkflow.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SharedWorkflow.t;
}

class SharedWorkflowRepository {
  const SharedWorkflowRepository._();

  /// Returns a list of [SharedWorkflow]s matching the given query parameters.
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
  Future<List<SharedWorkflow>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SharedWorkflowTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SharedWorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SharedWorkflowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SharedWorkflow>(
      where: where?.call(SharedWorkflow.t),
      orderBy: orderBy?.call(SharedWorkflow.t),
      orderByList: orderByList?.call(SharedWorkflow.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SharedWorkflow] matching the given query parameters.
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
  Future<SharedWorkflow?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SharedWorkflowTable>? where,
    int? offset,
    _i1.OrderByBuilder<SharedWorkflowTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SharedWorkflowTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SharedWorkflow>(
      where: where?.call(SharedWorkflow.t),
      orderBy: orderBy?.call(SharedWorkflow.t),
      orderByList: orderByList?.call(SharedWorkflow.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SharedWorkflow] by its [id] or null if no such row exists.
  Future<SharedWorkflow?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SharedWorkflow>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SharedWorkflow]s in the list and returns the inserted rows.
  ///
  /// The returned [SharedWorkflow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SharedWorkflow>> insert(
    _i1.Session session,
    List<SharedWorkflow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SharedWorkflow>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SharedWorkflow] and returns the inserted row.
  ///
  /// The returned [SharedWorkflow] will have its `id` field set.
  Future<SharedWorkflow> insertRow(
    _i1.Session session,
    SharedWorkflow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SharedWorkflow>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SharedWorkflow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SharedWorkflow>> update(
    _i1.Session session,
    List<SharedWorkflow> rows, {
    _i1.ColumnSelections<SharedWorkflowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SharedWorkflow>(
      rows,
      columns: columns?.call(SharedWorkflow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SharedWorkflow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SharedWorkflow> updateRow(
    _i1.Session session,
    SharedWorkflow row, {
    _i1.ColumnSelections<SharedWorkflowTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SharedWorkflow>(
      row,
      columns: columns?.call(SharedWorkflow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SharedWorkflow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SharedWorkflow?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<SharedWorkflowUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<SharedWorkflow>(
      id,
      columnValues: columnValues(SharedWorkflow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SharedWorkflow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<SharedWorkflow>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<SharedWorkflowUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<SharedWorkflowTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SharedWorkflowTable>? orderBy,
    _i1.OrderByListBuilder<SharedWorkflowTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<SharedWorkflow>(
      columnValues: columnValues(SharedWorkflow.t.updateTable),
      where: where(SharedWorkflow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SharedWorkflow.t),
      orderByList: orderByList?.call(SharedWorkflow.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [SharedWorkflow]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SharedWorkflow>> delete(
    _i1.Session session,
    List<SharedWorkflow> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SharedWorkflow>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SharedWorkflow].
  Future<SharedWorkflow> deleteRow(
    _i1.Session session,
    SharedWorkflow row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SharedWorkflow>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SharedWorkflow>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SharedWorkflowTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SharedWorkflow>(
      where: where(SharedWorkflow.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SharedWorkflowTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SharedWorkflow>(
      where: where?.call(SharedWorkflow.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
