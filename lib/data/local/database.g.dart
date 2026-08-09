// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CursosTableTable extends CursosTable
    with TableInfo<$CursosTableTable, CursosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CursosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usuarioIdMeta = const VerificationMeta(
    'usuarioId',
  );
  @override
  late final GeneratedColumn<String> usuarioId = GeneratedColumn<String>(
    'usuario_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nivelActualMeta = const VerificationMeta(
    'nivelActual',
  );
  @override
  late final GeneratedColumn<String> nivelActual = GeneratedColumn<String>(
    'nivel_actual',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('activo'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    usuarioId,
    nombre,
    categoria,
    nivelActual,
    descripcion,
    estado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cursos_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CursosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('usuario_id')) {
      context.handle(
        _usuarioIdMeta,
        usuarioId.isAcceptableOrUnknown(data['usuario_id']!, _usuarioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_usuarioIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('nivel_actual')) {
      context.handle(
        _nivelActualMeta,
        nivelActual.isAcceptableOrUnknown(
          data['nivel_actual']!,
          _nivelActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nivelActualMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CursosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CursosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      usuarioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usuario_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      nivelActual: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nivel_actual'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
    );
  }

  @override
  $CursosTableTable createAlias(String alias) {
    return $CursosTableTable(attachedDatabase, alias);
  }
}

class CursosTableData extends DataClass implements Insertable<CursosTableData> {
  final String id;
  final String usuarioId;
  final String nombre;
  final String categoria;
  final String nivelActual;
  final String? descripcion;
  final String estado;
  const CursosTableData({
    required this.id,
    required this.usuarioId,
    required this.nombre,
    required this.categoria,
    required this.nivelActual,
    this.descripcion,
    required this.estado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['usuario_id'] = Variable<String>(usuarioId);
    map['nombre'] = Variable<String>(nombre);
    map['categoria'] = Variable<String>(categoria);
    map['nivel_actual'] = Variable<String>(nivelActual);
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['estado'] = Variable<String>(estado);
    return map;
  }

  CursosTableCompanion toCompanion(bool nullToAbsent) {
    return CursosTableCompanion(
      id: Value(id),
      usuarioId: Value(usuarioId),
      nombre: Value(nombre),
      categoria: Value(categoria),
      nivelActual: Value(nivelActual),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      estado: Value(estado),
    );
  }

  factory CursosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CursosTableData(
      id: serializer.fromJson<String>(json['id']),
      usuarioId: serializer.fromJson<String>(json['usuarioId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      categoria: serializer.fromJson<String>(json['categoria']),
      nivelActual: serializer.fromJson<String>(json['nivelActual']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      estado: serializer.fromJson<String>(json['estado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'usuarioId': serializer.toJson<String>(usuarioId),
      'nombre': serializer.toJson<String>(nombre),
      'categoria': serializer.toJson<String>(categoria),
      'nivelActual': serializer.toJson<String>(nivelActual),
      'descripcion': serializer.toJson<String?>(descripcion),
      'estado': serializer.toJson<String>(estado),
    };
  }

  CursosTableData copyWith({
    String? id,
    String? usuarioId,
    String? nombre,
    String? categoria,
    String? nivelActual,
    Value<String?> descripcion = const Value.absent(),
    String? estado,
  }) => CursosTableData(
    id: id ?? this.id,
    usuarioId: usuarioId ?? this.usuarioId,
    nombre: nombre ?? this.nombre,
    categoria: categoria ?? this.categoria,
    nivelActual: nivelActual ?? this.nivelActual,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    estado: estado ?? this.estado,
  );
  CursosTableData copyWithCompanion(CursosTableCompanion data) {
    return CursosTableData(
      id: data.id.present ? data.id.value : this.id,
      usuarioId: data.usuarioId.present ? data.usuarioId.value : this.usuarioId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      nivelActual: data.nivelActual.present
          ? data.nivelActual.value
          : this.nivelActual,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      estado: data.estado.present ? data.estado.value : this.estado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CursosTableData(')
          ..write('id: $id, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('nombre: $nombre, ')
          ..write('categoria: $categoria, ')
          ..write('nivelActual: $nivelActual, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    usuarioId,
    nombre,
    categoria,
    nivelActual,
    descripcion,
    estado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursosTableData &&
          other.id == this.id &&
          other.usuarioId == this.usuarioId &&
          other.nombre == this.nombre &&
          other.categoria == this.categoria &&
          other.nivelActual == this.nivelActual &&
          other.descripcion == this.descripcion &&
          other.estado == this.estado);
}

class CursosTableCompanion extends UpdateCompanion<CursosTableData> {
  final Value<String> id;
  final Value<String> usuarioId;
  final Value<String> nombre;
  final Value<String> categoria;
  final Value<String> nivelActual;
  final Value<String?> descripcion;
  final Value<String> estado;
  final Value<int> rowid;
  const CursosTableCompanion({
    this.id = const Value.absent(),
    this.usuarioId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.categoria = const Value.absent(),
    this.nivelActual = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CursosTableCompanion.insert({
    required String id,
    required String usuarioId,
    required String nombre,
    required String categoria,
    required String nivelActual,
    this.descripcion = const Value.absent(),
    this.estado = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       usuarioId = Value(usuarioId),
       nombre = Value(nombre),
       categoria = Value(categoria),
       nivelActual = Value(nivelActual);
  static Insertable<CursosTableData> custom({
    Expression<String>? id,
    Expression<String>? usuarioId,
    Expression<String>? nombre,
    Expression<String>? categoria,
    Expression<String>? nivelActual,
    Expression<String>? descripcion,
    Expression<String>? estado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (usuarioId != null) 'usuario_id': usuarioId,
      if (nombre != null) 'nombre': nombre,
      if (categoria != null) 'categoria': categoria,
      if (nivelActual != null) 'nivel_actual': nivelActual,
      if (descripcion != null) 'descripcion': descripcion,
      if (estado != null) 'estado': estado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CursosTableCompanion copyWith({
    Value<String>? id,
    Value<String>? usuarioId,
    Value<String>? nombre,
    Value<String>? categoria,
    Value<String>? nivelActual,
    Value<String?>? descripcion,
    Value<String>? estado,
    Value<int>? rowid,
  }) {
    return CursosTableCompanion(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      nombre: nombre ?? this.nombre,
      categoria: categoria ?? this.categoria,
      nivelActual: nivelActual ?? this.nivelActual,
      descripcion: descripcion ?? this.descripcion,
      estado: estado ?? this.estado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (usuarioId.present) {
      map['usuario_id'] = Variable<String>(usuarioId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (nivelActual.present) {
      map['nivel_actual'] = Variable<String>(nivelActual.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CursosTableCompanion(')
          ..write('id: $id, ')
          ..write('usuarioId: $usuarioId, ')
          ..write('nombre: $nombre, ')
          ..write('categoria: $categoria, ')
          ..write('nivelActual: $nivelActual, ')
          ..write('descripcion: $descripcion, ')
          ..write('estado: $estado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CursosTableTable cursosTable = $CursosTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cursosTable];
}

typedef $$CursosTableTableCreateCompanionBuilder =
    CursosTableCompanion Function({
      required String id,
      required String usuarioId,
      required String nombre,
      required String categoria,
      required String nivelActual,
      Value<String?> descripcion,
      Value<String> estado,
      Value<int> rowid,
    });
typedef $$CursosTableTableUpdateCompanionBuilder =
    CursosTableCompanion Function({
      Value<String> id,
      Value<String> usuarioId,
      Value<String> nombre,
      Value<String> categoria,
      Value<String> nivelActual,
      Value<String?> descripcion,
      Value<String> estado,
      Value<int> rowid,
    });

class $$CursosTableTableFilterComposer
    extends Composer<_$AppDatabase, $CursosTableTable> {
  $$CursosTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usuarioId => $composableBuilder(
    column: $table.usuarioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nivelActual => $composableBuilder(
    column: $table.nivelActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CursosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CursosTableTable> {
  $$CursosTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usuarioId => $composableBuilder(
    column: $table.usuarioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nivelActual => $composableBuilder(
    column: $table.nivelActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CursosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CursosTableTable> {
  $$CursosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get usuarioId =>
      $composableBuilder(column: $table.usuarioId, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get nivelActual => $composableBuilder(
    column: $table.nivelActual,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);
}

class $$CursosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CursosTableTable,
          CursosTableData,
          $$CursosTableTableFilterComposer,
          $$CursosTableTableOrderingComposer,
          $$CursosTableTableAnnotationComposer,
          $$CursosTableTableCreateCompanionBuilder,
          $$CursosTableTableUpdateCompanionBuilder,
          (
            CursosTableData,
            BaseReferences<_$AppDatabase, $CursosTableTable, CursosTableData>,
          ),
          CursosTableData,
          PrefetchHooks Function()
        > {
  $$CursosTableTableTableManager(_$AppDatabase db, $CursosTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CursosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CursosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CursosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> usuarioId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<String> nivelActual = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CursosTableCompanion(
                id: id,
                usuarioId: usuarioId,
                nombre: nombre,
                categoria: categoria,
                nivelActual: nivelActual,
                descripcion: descripcion,
                estado: estado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String usuarioId,
                required String nombre,
                required String categoria,
                required String nivelActual,
                Value<String?> descripcion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CursosTableCompanion.insert(
                id: id,
                usuarioId: usuarioId,
                nombre: nombre,
                categoria: categoria,
                nivelActual: nivelActual,
                descripcion: descripcion,
                estado: estado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CursosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CursosTableTable,
      CursosTableData,
      $$CursosTableTableFilterComposer,
      $$CursosTableTableOrderingComposer,
      $$CursosTableTableAnnotationComposer,
      $$CursosTableTableCreateCompanionBuilder,
      $$CursosTableTableUpdateCompanionBuilder,
      (
        CursosTableData,
        BaseReferences<_$AppDatabase, $CursosTableTable, CursosTableData>,
      ),
      CursosTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CursosTableTableTableManager get cursosTable =>
      $$CursosTableTableTableManager(_db, _db.cursosTable);
}
