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

class $CiclosTableTable extends CiclosTable
    with TableInfo<$CiclosTableTable, CiclosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CiclosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cursoIdMeta = const VerificationMeta(
    'cursoId',
  );
  @override
  late final GeneratedColumn<String> cursoId = GeneratedColumn<String>(
    'curso_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profesorIdMeta = const VerificationMeta(
    'profesorId',
  );
  @override
  late final GeneratedColumn<String> profesorId = GeneratedColumn<String>(
    'profesor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeroCicloMeta = const VerificationMeta(
    'numeroCiclo',
  );
  @override
  late final GeneratedColumn<int> numeroCiclo = GeneratedColumn<int>(
    'numero_ciclo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anioMeta = const VerificationMeta('anio');
  @override
  late final GeneratedColumn<int> anio = GeneratedColumn<int>(
    'anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalClasesMeta = const VerificationMeta(
    'totalClases',
  );
  @override
  late final GeneratedColumn<int> totalClases = GeneratedColumn<int>(
    'total_clases',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diasClaseMeta = const VerificationMeta(
    'diasClase',
  );
  @override
  late final GeneratedColumn<String> diasClase = GeneratedColumn<String>(
    'dias_clase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horaInicioMeta = const VerificationMeta(
    'horaInicio',
  );
  @override
  late final GeneratedColumn<String> horaInicio = GeneratedColumn<String>(
    'hora_inicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horaFinMeta = const VerificationMeta(
    'horaFin',
  );
  @override
  late final GeneratedColumn<String> horaFin = GeneratedColumn<String>(
    'hora_fin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<DateTime> fechaInicio = GeneratedColumn<DateTime>(
    'fecha_inicio',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaFinMeta = const VerificationMeta(
    'fechaFin',
  );
  @override
  late final GeneratedColumn<DateTime> fechaFin = GeneratedColumn<DateTime>(
    'fecha_fin',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lugarMeta = const VerificationMeta('lugar');
  @override
  late final GeneratedColumn<String> lugar = GeneratedColumn<String>(
    'lugar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cursoId,
    profesorId,
    numeroCiclo,
    anio,
    totalClases,
    diasClase,
    horaInicio,
    horaFin,
    fechaInicio,
    fechaFin,
    lugar,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ciclos_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CiclosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('curso_id')) {
      context.handle(
        _cursoIdMeta,
        cursoId.isAcceptableOrUnknown(data['curso_id']!, _cursoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cursoIdMeta);
    }
    if (data.containsKey('profesor_id')) {
      context.handle(
        _profesorIdMeta,
        profesorId.isAcceptableOrUnknown(data['profesor_id']!, _profesorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profesorIdMeta);
    }
    if (data.containsKey('numero_ciclo')) {
      context.handle(
        _numeroCicloMeta,
        numeroCiclo.isAcceptableOrUnknown(
          data['numero_ciclo']!,
          _numeroCicloMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroCicloMeta);
    }
    if (data.containsKey('anio')) {
      context.handle(
        _anioMeta,
        anio.isAcceptableOrUnknown(data['anio']!, _anioMeta),
      );
    } else if (isInserting) {
      context.missing(_anioMeta);
    }
    if (data.containsKey('total_clases')) {
      context.handle(
        _totalClasesMeta,
        totalClases.isAcceptableOrUnknown(
          data['total_clases']!,
          _totalClasesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalClasesMeta);
    }
    if (data.containsKey('dias_clase')) {
      context.handle(
        _diasClaseMeta,
        diasClase.isAcceptableOrUnknown(data['dias_clase']!, _diasClaseMeta),
      );
    } else if (isInserting) {
      context.missing(_diasClaseMeta);
    }
    if (data.containsKey('hora_inicio')) {
      context.handle(
        _horaInicioMeta,
        horaInicio.isAcceptableOrUnknown(data['hora_inicio']!, _horaInicioMeta),
      );
    } else if (isInserting) {
      context.missing(_horaInicioMeta);
    }
    if (data.containsKey('hora_fin')) {
      context.handle(
        _horaFinMeta,
        horaFin.isAcceptableOrUnknown(data['hora_fin']!, _horaFinMeta),
      );
    } else if (isInserting) {
      context.missing(_horaFinMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    if (data.containsKey('fecha_fin')) {
      context.handle(
        _fechaFinMeta,
        fechaFin.isAcceptableOrUnknown(data['fecha_fin']!, _fechaFinMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaFinMeta);
    }
    if (data.containsKey('lugar')) {
      context.handle(
        _lugarMeta,
        lugar.isAcceptableOrUnknown(data['lugar']!, _lugarMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CiclosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CiclosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cursoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}curso_id'],
      )!,
      profesorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profesor_id'],
      )!,
      numeroCiclo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_ciclo'],
      )!,
      anio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anio'],
      )!,
      totalClases: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_clases'],
      )!,
      diasClase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dias_clase'],
      )!,
      horaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hora_inicio'],
      )!,
      horaFin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hora_fin'],
      )!,
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_inicio'],
      )!,
      fechaFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_fin'],
      )!,
      lugar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lugar'],
      ),
    );
  }

  @override
  $CiclosTableTable createAlias(String alias) {
    return $CiclosTableTable(attachedDatabase, alias);
  }
}

class CiclosTableData extends DataClass implements Insertable<CiclosTableData> {
  final String id;
  final String cursoId;
  final String profesorId;
  final int numeroCiclo;
  final int anio;
  final int totalClases;
  final String diasClase;
  final String horaInicio;
  final String horaFin;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String? lugar;
  const CiclosTableData({
    required this.id,
    required this.cursoId,
    required this.profesorId,
    required this.numeroCiclo,
    required this.anio,
    required this.totalClases,
    required this.diasClase,
    required this.horaInicio,
    required this.horaFin,
    required this.fechaInicio,
    required this.fechaFin,
    this.lugar,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['curso_id'] = Variable<String>(cursoId);
    map['profesor_id'] = Variable<String>(profesorId);
    map['numero_ciclo'] = Variable<int>(numeroCiclo);
    map['anio'] = Variable<int>(anio);
    map['total_clases'] = Variable<int>(totalClases);
    map['dias_clase'] = Variable<String>(diasClase);
    map['hora_inicio'] = Variable<String>(horaInicio);
    map['hora_fin'] = Variable<String>(horaFin);
    map['fecha_inicio'] = Variable<DateTime>(fechaInicio);
    map['fecha_fin'] = Variable<DateTime>(fechaFin);
    if (!nullToAbsent || lugar != null) {
      map['lugar'] = Variable<String>(lugar);
    }
    return map;
  }

  CiclosTableCompanion toCompanion(bool nullToAbsent) {
    return CiclosTableCompanion(
      id: Value(id),
      cursoId: Value(cursoId),
      profesorId: Value(profesorId),
      numeroCiclo: Value(numeroCiclo),
      anio: Value(anio),
      totalClases: Value(totalClases),
      diasClase: Value(diasClase),
      horaInicio: Value(horaInicio),
      horaFin: Value(horaFin),
      fechaInicio: Value(fechaInicio),
      fechaFin: Value(fechaFin),
      lugar: lugar == null && nullToAbsent
          ? const Value.absent()
          : Value(lugar),
    );
  }

  factory CiclosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CiclosTableData(
      id: serializer.fromJson<String>(json['id']),
      cursoId: serializer.fromJson<String>(json['cursoId']),
      profesorId: serializer.fromJson<String>(json['profesorId']),
      numeroCiclo: serializer.fromJson<int>(json['numeroCiclo']),
      anio: serializer.fromJson<int>(json['anio']),
      totalClases: serializer.fromJson<int>(json['totalClases']),
      diasClase: serializer.fromJson<String>(json['diasClase']),
      horaInicio: serializer.fromJson<String>(json['horaInicio']),
      horaFin: serializer.fromJson<String>(json['horaFin']),
      fechaInicio: serializer.fromJson<DateTime>(json['fechaInicio']),
      fechaFin: serializer.fromJson<DateTime>(json['fechaFin']),
      lugar: serializer.fromJson<String?>(json['lugar']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cursoId': serializer.toJson<String>(cursoId),
      'profesorId': serializer.toJson<String>(profesorId),
      'numeroCiclo': serializer.toJson<int>(numeroCiclo),
      'anio': serializer.toJson<int>(anio),
      'totalClases': serializer.toJson<int>(totalClases),
      'diasClase': serializer.toJson<String>(diasClase),
      'horaInicio': serializer.toJson<String>(horaInicio),
      'horaFin': serializer.toJson<String>(horaFin),
      'fechaInicio': serializer.toJson<DateTime>(fechaInicio),
      'fechaFin': serializer.toJson<DateTime>(fechaFin),
      'lugar': serializer.toJson<String?>(lugar),
    };
  }

  CiclosTableData copyWith({
    String? id,
    String? cursoId,
    String? profesorId,
    int? numeroCiclo,
    int? anio,
    int? totalClases,
    String? diasClase,
    String? horaInicio,
    String? horaFin,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    Value<String?> lugar = const Value.absent(),
  }) => CiclosTableData(
    id: id ?? this.id,
    cursoId: cursoId ?? this.cursoId,
    profesorId: profesorId ?? this.profesorId,
    numeroCiclo: numeroCiclo ?? this.numeroCiclo,
    anio: anio ?? this.anio,
    totalClases: totalClases ?? this.totalClases,
    diasClase: diasClase ?? this.diasClase,
    horaInicio: horaInicio ?? this.horaInicio,
    horaFin: horaFin ?? this.horaFin,
    fechaInicio: fechaInicio ?? this.fechaInicio,
    fechaFin: fechaFin ?? this.fechaFin,
    lugar: lugar.present ? lugar.value : this.lugar,
  );
  CiclosTableData copyWithCompanion(CiclosTableCompanion data) {
    return CiclosTableData(
      id: data.id.present ? data.id.value : this.id,
      cursoId: data.cursoId.present ? data.cursoId.value : this.cursoId,
      profesorId: data.profesorId.present
          ? data.profesorId.value
          : this.profesorId,
      numeroCiclo: data.numeroCiclo.present
          ? data.numeroCiclo.value
          : this.numeroCiclo,
      anio: data.anio.present ? data.anio.value : this.anio,
      totalClases: data.totalClases.present
          ? data.totalClases.value
          : this.totalClases,
      diasClase: data.diasClase.present ? data.diasClase.value : this.diasClase,
      horaInicio: data.horaInicio.present
          ? data.horaInicio.value
          : this.horaInicio,
      horaFin: data.horaFin.present ? data.horaFin.value : this.horaFin,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      lugar: data.lugar.present ? data.lugar.value : this.lugar,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CiclosTableData(')
          ..write('id: $id, ')
          ..write('cursoId: $cursoId, ')
          ..write('profesorId: $profesorId, ')
          ..write('numeroCiclo: $numeroCiclo, ')
          ..write('anio: $anio, ')
          ..write('totalClases: $totalClases, ')
          ..write('diasClase: $diasClase, ')
          ..write('horaInicio: $horaInicio, ')
          ..write('horaFin: $horaFin, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('lugar: $lugar')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cursoId,
    profesorId,
    numeroCiclo,
    anio,
    totalClases,
    diasClase,
    horaInicio,
    horaFin,
    fechaInicio,
    fechaFin,
    lugar,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CiclosTableData &&
          other.id == this.id &&
          other.cursoId == this.cursoId &&
          other.profesorId == this.profesorId &&
          other.numeroCiclo == this.numeroCiclo &&
          other.anio == this.anio &&
          other.totalClases == this.totalClases &&
          other.diasClase == this.diasClase &&
          other.horaInicio == this.horaInicio &&
          other.horaFin == this.horaFin &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaFin == this.fechaFin &&
          other.lugar == this.lugar);
}

class CiclosTableCompanion extends UpdateCompanion<CiclosTableData> {
  final Value<String> id;
  final Value<String> cursoId;
  final Value<String> profesorId;
  final Value<int> numeroCiclo;
  final Value<int> anio;
  final Value<int> totalClases;
  final Value<String> diasClase;
  final Value<String> horaInicio;
  final Value<String> horaFin;
  final Value<DateTime> fechaInicio;
  final Value<DateTime> fechaFin;
  final Value<String?> lugar;
  final Value<int> rowid;
  const CiclosTableCompanion({
    this.id = const Value.absent(),
    this.cursoId = const Value.absent(),
    this.profesorId = const Value.absent(),
    this.numeroCiclo = const Value.absent(),
    this.anio = const Value.absent(),
    this.totalClases = const Value.absent(),
    this.diasClase = const Value.absent(),
    this.horaInicio = const Value.absent(),
    this.horaFin = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.lugar = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CiclosTableCompanion.insert({
    required String id,
    required String cursoId,
    required String profesorId,
    required int numeroCiclo,
    required int anio,
    required int totalClases,
    required String diasClase,
    required String horaInicio,
    required String horaFin,
    required DateTime fechaInicio,
    required DateTime fechaFin,
    this.lugar = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cursoId = Value(cursoId),
       profesorId = Value(profesorId),
       numeroCiclo = Value(numeroCiclo),
       anio = Value(anio),
       totalClases = Value(totalClases),
       diasClase = Value(diasClase),
       horaInicio = Value(horaInicio),
       horaFin = Value(horaFin),
       fechaInicio = Value(fechaInicio),
       fechaFin = Value(fechaFin);
  static Insertable<CiclosTableData> custom({
    Expression<String>? id,
    Expression<String>? cursoId,
    Expression<String>? profesorId,
    Expression<int>? numeroCiclo,
    Expression<int>? anio,
    Expression<int>? totalClases,
    Expression<String>? diasClase,
    Expression<String>? horaInicio,
    Expression<String>? horaFin,
    Expression<DateTime>? fechaInicio,
    Expression<DateTime>? fechaFin,
    Expression<String>? lugar,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cursoId != null) 'curso_id': cursoId,
      if (profesorId != null) 'profesor_id': profesorId,
      if (numeroCiclo != null) 'numero_ciclo': numeroCiclo,
      if (anio != null) 'anio': anio,
      if (totalClases != null) 'total_clases': totalClases,
      if (diasClase != null) 'dias_clase': diasClase,
      if (horaInicio != null) 'hora_inicio': horaInicio,
      if (horaFin != null) 'hora_fin': horaFin,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (lugar != null) 'lugar': lugar,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CiclosTableCompanion copyWith({
    Value<String>? id,
    Value<String>? cursoId,
    Value<String>? profesorId,
    Value<int>? numeroCiclo,
    Value<int>? anio,
    Value<int>? totalClases,
    Value<String>? diasClase,
    Value<String>? horaInicio,
    Value<String>? horaFin,
    Value<DateTime>? fechaInicio,
    Value<DateTime>? fechaFin,
    Value<String?>? lugar,
    Value<int>? rowid,
  }) {
    return CiclosTableCompanion(
      id: id ?? this.id,
      cursoId: cursoId ?? this.cursoId,
      profesorId: profesorId ?? this.profesorId,
      numeroCiclo: numeroCiclo ?? this.numeroCiclo,
      anio: anio ?? this.anio,
      totalClases: totalClases ?? this.totalClases,
      diasClase: diasClase ?? this.diasClase,
      horaInicio: horaInicio ?? this.horaInicio,
      horaFin: horaFin ?? this.horaFin,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      lugar: lugar ?? this.lugar,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cursoId.present) {
      map['curso_id'] = Variable<String>(cursoId.value);
    }
    if (profesorId.present) {
      map['profesor_id'] = Variable<String>(profesorId.value);
    }
    if (numeroCiclo.present) {
      map['numero_ciclo'] = Variable<int>(numeroCiclo.value);
    }
    if (anio.present) {
      map['anio'] = Variable<int>(anio.value);
    }
    if (totalClases.present) {
      map['total_clases'] = Variable<int>(totalClases.value);
    }
    if (diasClase.present) {
      map['dias_clase'] = Variable<String>(diasClase.value);
    }
    if (horaInicio.present) {
      map['hora_inicio'] = Variable<String>(horaInicio.value);
    }
    if (horaFin.present) {
      map['hora_fin'] = Variable<String>(horaFin.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<DateTime>(fechaInicio.value);
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<DateTime>(fechaFin.value);
    }
    if (lugar.present) {
      map['lugar'] = Variable<String>(lugar.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CiclosTableCompanion(')
          ..write('id: $id, ')
          ..write('cursoId: $cursoId, ')
          ..write('profesorId: $profesorId, ')
          ..write('numeroCiclo: $numeroCiclo, ')
          ..write('anio: $anio, ')
          ..write('totalClases: $totalClases, ')
          ..write('diasClase: $diasClase, ')
          ..write('horaInicio: $horaInicio, ')
          ..write('horaFin: $horaFin, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('lugar: $lugar, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClasesTableTable extends ClasesTable
    with TableInfo<$ClasesTableTable, ClasesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClasesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cicloIdMeta = const VerificationMeta(
    'cicloId',
  );
  @override
  late final GeneratedColumn<String> cicloId = GeneratedColumn<String>(
    'ciclo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeroClaseMeta = const VerificationMeta(
    'numeroClase',
  );
  @override
  late final GeneratedColumn<int> numeroClase = GeneratedColumn<int>(
    'numero_clase',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendiente'),
  );
  static const VerificationMeta _asistioMeta = const VerificationMeta(
    'asistio',
  );
  @override
  late final GeneratedColumn<bool> asistio = GeneratedColumn<bool>(
    'asistio',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("asistio" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _esEvaluacionMeta = const VerificationMeta(
    'esEvaluacion',
  );
  @override
  late final GeneratedColumn<bool> esEvaluacion = GeneratedColumn<bool>(
    'es_evaluacion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_evaluacion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _observacionesMeta = const VerificationMeta(
    'observaciones',
  );
  @override
  late final GeneratedColumn<String> observaciones = GeneratedColumn<String>(
    'observaciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cicloId,
    numeroClase,
    fecha,
    estado,
    asistio,
    esEvaluacion,
    observaciones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clases_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClasesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ciclo_id')) {
      context.handle(
        _cicloIdMeta,
        cicloId.isAcceptableOrUnknown(data['ciclo_id']!, _cicloIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cicloIdMeta);
    }
    if (data.containsKey('numero_clase')) {
      context.handle(
        _numeroClaseMeta,
        numeroClase.isAcceptableOrUnknown(
          data['numero_clase']!,
          _numeroClaseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroClaseMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('asistio')) {
      context.handle(
        _asistioMeta,
        asistio.isAcceptableOrUnknown(data['asistio']!, _asistioMeta),
      );
    }
    if (data.containsKey('es_evaluacion')) {
      context.handle(
        _esEvaluacionMeta,
        esEvaluacion.isAcceptableOrUnknown(
          data['es_evaluacion']!,
          _esEvaluacionMeta,
        ),
      );
    }
    if (data.containsKey('observaciones')) {
      context.handle(
        _observacionesMeta,
        observaciones.isAcceptableOrUnknown(
          data['observaciones']!,
          _observacionesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClasesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClasesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cicloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ciclo_id'],
      )!,
      numeroClase: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_clase'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      asistio: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}asistio'],
      )!,
      esEvaluacion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_evaluacion'],
      )!,
      observaciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observaciones'],
      ),
    );
  }

  @override
  $ClasesTableTable createAlias(String alias) {
    return $ClasesTableTable(attachedDatabase, alias);
  }
}

class ClasesTableData extends DataClass implements Insertable<ClasesTableData> {
  final String id;
  final String cicloId;
  final int numeroClase;
  final DateTime fecha;
  final String estado;
  final bool asistio;
  final bool esEvaluacion;
  final String? observaciones;
  const ClasesTableData({
    required this.id,
    required this.cicloId,
    required this.numeroClase,
    required this.fecha,
    required this.estado,
    required this.asistio,
    required this.esEvaluacion,
    this.observaciones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ciclo_id'] = Variable<String>(cicloId);
    map['numero_clase'] = Variable<int>(numeroClase);
    map['fecha'] = Variable<DateTime>(fecha);
    map['estado'] = Variable<String>(estado);
    map['asistio'] = Variable<bool>(asistio);
    map['es_evaluacion'] = Variable<bool>(esEvaluacion);
    if (!nullToAbsent || observaciones != null) {
      map['observaciones'] = Variable<String>(observaciones);
    }
    return map;
  }

  ClasesTableCompanion toCompanion(bool nullToAbsent) {
    return ClasesTableCompanion(
      id: Value(id),
      cicloId: Value(cicloId),
      numeroClase: Value(numeroClase),
      fecha: Value(fecha),
      estado: Value(estado),
      asistio: Value(asistio),
      esEvaluacion: Value(esEvaluacion),
      observaciones: observaciones == null && nullToAbsent
          ? const Value.absent()
          : Value(observaciones),
    );
  }

  factory ClasesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClasesTableData(
      id: serializer.fromJson<String>(json['id']),
      cicloId: serializer.fromJson<String>(json['cicloId']),
      numeroClase: serializer.fromJson<int>(json['numeroClase']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      estado: serializer.fromJson<String>(json['estado']),
      asistio: serializer.fromJson<bool>(json['asistio']),
      esEvaluacion: serializer.fromJson<bool>(json['esEvaluacion']),
      observaciones: serializer.fromJson<String?>(json['observaciones']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cicloId': serializer.toJson<String>(cicloId),
      'numeroClase': serializer.toJson<int>(numeroClase),
      'fecha': serializer.toJson<DateTime>(fecha),
      'estado': serializer.toJson<String>(estado),
      'asistio': serializer.toJson<bool>(asistio),
      'esEvaluacion': serializer.toJson<bool>(esEvaluacion),
      'observaciones': serializer.toJson<String?>(observaciones),
    };
  }

  ClasesTableData copyWith({
    String? id,
    String? cicloId,
    int? numeroClase,
    DateTime? fecha,
    String? estado,
    bool? asistio,
    bool? esEvaluacion,
    Value<String?> observaciones = const Value.absent(),
  }) => ClasesTableData(
    id: id ?? this.id,
    cicloId: cicloId ?? this.cicloId,
    numeroClase: numeroClase ?? this.numeroClase,
    fecha: fecha ?? this.fecha,
    estado: estado ?? this.estado,
    asistio: asistio ?? this.asistio,
    esEvaluacion: esEvaluacion ?? this.esEvaluacion,
    observaciones: observaciones.present
        ? observaciones.value
        : this.observaciones,
  );
  ClasesTableData copyWithCompanion(ClasesTableCompanion data) {
    return ClasesTableData(
      id: data.id.present ? data.id.value : this.id,
      cicloId: data.cicloId.present ? data.cicloId.value : this.cicloId,
      numeroClase: data.numeroClase.present
          ? data.numeroClase.value
          : this.numeroClase,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      estado: data.estado.present ? data.estado.value : this.estado,
      asistio: data.asistio.present ? data.asistio.value : this.asistio,
      esEvaluacion: data.esEvaluacion.present
          ? data.esEvaluacion.value
          : this.esEvaluacion,
      observaciones: data.observaciones.present
          ? data.observaciones.value
          : this.observaciones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClasesTableData(')
          ..write('id: $id, ')
          ..write('cicloId: $cicloId, ')
          ..write('numeroClase: $numeroClase, ')
          ..write('fecha: $fecha, ')
          ..write('estado: $estado, ')
          ..write('asistio: $asistio, ')
          ..write('esEvaluacion: $esEvaluacion, ')
          ..write('observaciones: $observaciones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cicloId,
    numeroClase,
    fecha,
    estado,
    asistio,
    esEvaluacion,
    observaciones,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClasesTableData &&
          other.id == this.id &&
          other.cicloId == this.cicloId &&
          other.numeroClase == this.numeroClase &&
          other.fecha == this.fecha &&
          other.estado == this.estado &&
          other.asistio == this.asistio &&
          other.esEvaluacion == this.esEvaluacion &&
          other.observaciones == this.observaciones);
}

class ClasesTableCompanion extends UpdateCompanion<ClasesTableData> {
  final Value<String> id;
  final Value<String> cicloId;
  final Value<int> numeroClase;
  final Value<DateTime> fecha;
  final Value<String> estado;
  final Value<bool> asistio;
  final Value<bool> esEvaluacion;
  final Value<String?> observaciones;
  final Value<int> rowid;
  const ClasesTableCompanion({
    this.id = const Value.absent(),
    this.cicloId = const Value.absent(),
    this.numeroClase = const Value.absent(),
    this.fecha = const Value.absent(),
    this.estado = const Value.absent(),
    this.asistio = const Value.absent(),
    this.esEvaluacion = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClasesTableCompanion.insert({
    required String id,
    required String cicloId,
    required int numeroClase,
    required DateTime fecha,
    this.estado = const Value.absent(),
    this.asistio = const Value.absent(),
    this.esEvaluacion = const Value.absent(),
    this.observaciones = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cicloId = Value(cicloId),
       numeroClase = Value(numeroClase),
       fecha = Value(fecha);
  static Insertable<ClasesTableData> custom({
    Expression<String>? id,
    Expression<String>? cicloId,
    Expression<int>? numeroClase,
    Expression<DateTime>? fecha,
    Expression<String>? estado,
    Expression<bool>? asistio,
    Expression<bool>? esEvaluacion,
    Expression<String>? observaciones,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cicloId != null) 'ciclo_id': cicloId,
      if (numeroClase != null) 'numero_clase': numeroClase,
      if (fecha != null) 'fecha': fecha,
      if (estado != null) 'estado': estado,
      if (asistio != null) 'asistio': asistio,
      if (esEvaluacion != null) 'es_evaluacion': esEvaluacion,
      if (observaciones != null) 'observaciones': observaciones,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClasesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? cicloId,
    Value<int>? numeroClase,
    Value<DateTime>? fecha,
    Value<String>? estado,
    Value<bool>? asistio,
    Value<bool>? esEvaluacion,
    Value<String?>? observaciones,
    Value<int>? rowid,
  }) {
    return ClasesTableCompanion(
      id: id ?? this.id,
      cicloId: cicloId ?? this.cicloId,
      numeroClase: numeroClase ?? this.numeroClase,
      fecha: fecha ?? this.fecha,
      estado: estado ?? this.estado,
      asistio: asistio ?? this.asistio,
      esEvaluacion: esEvaluacion ?? this.esEvaluacion,
      observaciones: observaciones ?? this.observaciones,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cicloId.present) {
      map['ciclo_id'] = Variable<String>(cicloId.value);
    }
    if (numeroClase.present) {
      map['numero_clase'] = Variable<int>(numeroClase.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (asistio.present) {
      map['asistio'] = Variable<bool>(asistio.value);
    }
    if (esEvaluacion.present) {
      map['es_evaluacion'] = Variable<bool>(esEvaluacion.value);
    }
    if (observaciones.present) {
      map['observaciones'] = Variable<String>(observaciones.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClasesTableCompanion(')
          ..write('id: $id, ')
          ..write('cicloId: $cicloId, ')
          ..write('numeroClase: $numeroClase, ')
          ..write('fecha: $fecha, ')
          ..write('estado: $estado, ')
          ..write('asistio: $asistio, ')
          ..write('esEvaluacion: $esEvaluacion, ')
          ..write('observaciones: $observaciones, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CursosTableTable cursosTable = $CursosTableTable(this);
  late final $CiclosTableTable ciclosTable = $CiclosTableTable(this);
  late final $ClasesTableTable clasesTable = $ClasesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cursosTable,
    ciclosTable,
    clasesTable,
  ];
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
typedef $$CiclosTableTableCreateCompanionBuilder =
    CiclosTableCompanion Function({
      required String id,
      required String cursoId,
      required String profesorId,
      required int numeroCiclo,
      required int anio,
      required int totalClases,
      required String diasClase,
      required String horaInicio,
      required String horaFin,
      required DateTime fechaInicio,
      required DateTime fechaFin,
      Value<String?> lugar,
      Value<int> rowid,
    });
typedef $$CiclosTableTableUpdateCompanionBuilder =
    CiclosTableCompanion Function({
      Value<String> id,
      Value<String> cursoId,
      Value<String> profesorId,
      Value<int> numeroCiclo,
      Value<int> anio,
      Value<int> totalClases,
      Value<String> diasClase,
      Value<String> horaInicio,
      Value<String> horaFin,
      Value<DateTime> fechaInicio,
      Value<DateTime> fechaFin,
      Value<String?> lugar,
      Value<int> rowid,
    });

class $$CiclosTableTableFilterComposer
    extends Composer<_$AppDatabase, $CiclosTableTable> {
  $$CiclosTableTableFilterComposer({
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

  ColumnFilters<String> get cursoId => $composableBuilder(
    column: $table.cursoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profesorId => $composableBuilder(
    column: $table.profesorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroCiclo => $composableBuilder(
    column: $table.numeroCiclo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalClases => $composableBuilder(
    column: $table.totalClases,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diasClase => $composableBuilder(
    column: $table.diasClase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get horaInicio => $composableBuilder(
    column: $table.horaInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get horaFin => $composableBuilder(
    column: $table.horaFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lugar => $composableBuilder(
    column: $table.lugar,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CiclosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CiclosTableTable> {
  $$CiclosTableTableOrderingComposer({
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

  ColumnOrderings<String> get cursoId => $composableBuilder(
    column: $table.cursoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profesorId => $composableBuilder(
    column: $table.profesorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroCiclo => $composableBuilder(
    column: $table.numeroCiclo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anio => $composableBuilder(
    column: $table.anio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalClases => $composableBuilder(
    column: $table.totalClases,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diasClase => $composableBuilder(
    column: $table.diasClase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get horaInicio => $composableBuilder(
    column: $table.horaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get horaFin => $composableBuilder(
    column: $table.horaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lugar => $composableBuilder(
    column: $table.lugar,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CiclosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CiclosTableTable> {
  $$CiclosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cursoId =>
      $composableBuilder(column: $table.cursoId, builder: (column) => column);

  GeneratedColumn<String> get profesorId => $composableBuilder(
    column: $table.profesorId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numeroCiclo => $composableBuilder(
    column: $table.numeroCiclo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get anio =>
      $composableBuilder(column: $table.anio, builder: (column) => column);

  GeneratedColumn<int> get totalClases => $composableBuilder(
    column: $table.totalClases,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diasClase =>
      $composableBuilder(column: $table.diasClase, builder: (column) => column);

  GeneratedColumn<String> get horaInicio => $composableBuilder(
    column: $table.horaInicio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get horaFin =>
      $composableBuilder(column: $table.horaFin, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<String> get lugar =>
      $composableBuilder(column: $table.lugar, builder: (column) => column);
}

class $$CiclosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CiclosTableTable,
          CiclosTableData,
          $$CiclosTableTableFilterComposer,
          $$CiclosTableTableOrderingComposer,
          $$CiclosTableTableAnnotationComposer,
          $$CiclosTableTableCreateCompanionBuilder,
          $$CiclosTableTableUpdateCompanionBuilder,
          (
            CiclosTableData,
            BaseReferences<_$AppDatabase, $CiclosTableTable, CiclosTableData>,
          ),
          CiclosTableData,
          PrefetchHooks Function()
        > {
  $$CiclosTableTableTableManager(_$AppDatabase db, $CiclosTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CiclosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CiclosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CiclosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cursoId = const Value.absent(),
                Value<String> profesorId = const Value.absent(),
                Value<int> numeroCiclo = const Value.absent(),
                Value<int> anio = const Value.absent(),
                Value<int> totalClases = const Value.absent(),
                Value<String> diasClase = const Value.absent(),
                Value<String> horaInicio = const Value.absent(),
                Value<String> horaFin = const Value.absent(),
                Value<DateTime> fechaInicio = const Value.absent(),
                Value<DateTime> fechaFin = const Value.absent(),
                Value<String?> lugar = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CiclosTableCompanion(
                id: id,
                cursoId: cursoId,
                profesorId: profesorId,
                numeroCiclo: numeroCiclo,
                anio: anio,
                totalClases: totalClases,
                diasClase: diasClase,
                horaInicio: horaInicio,
                horaFin: horaFin,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                lugar: lugar,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cursoId,
                required String profesorId,
                required int numeroCiclo,
                required int anio,
                required int totalClases,
                required String diasClase,
                required String horaInicio,
                required String horaFin,
                required DateTime fechaInicio,
                required DateTime fechaFin,
                Value<String?> lugar = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CiclosTableCompanion.insert(
                id: id,
                cursoId: cursoId,
                profesorId: profesorId,
                numeroCiclo: numeroCiclo,
                anio: anio,
                totalClases: totalClases,
                diasClase: diasClase,
                horaInicio: horaInicio,
                horaFin: horaFin,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                lugar: lugar,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CiclosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CiclosTableTable,
      CiclosTableData,
      $$CiclosTableTableFilterComposer,
      $$CiclosTableTableOrderingComposer,
      $$CiclosTableTableAnnotationComposer,
      $$CiclosTableTableCreateCompanionBuilder,
      $$CiclosTableTableUpdateCompanionBuilder,
      (
        CiclosTableData,
        BaseReferences<_$AppDatabase, $CiclosTableTable, CiclosTableData>,
      ),
      CiclosTableData,
      PrefetchHooks Function()
    >;
typedef $$ClasesTableTableCreateCompanionBuilder =
    ClasesTableCompanion Function({
      required String id,
      required String cicloId,
      required int numeroClase,
      required DateTime fecha,
      Value<String> estado,
      Value<bool> asistio,
      Value<bool> esEvaluacion,
      Value<String?> observaciones,
      Value<int> rowid,
    });
typedef $$ClasesTableTableUpdateCompanionBuilder =
    ClasesTableCompanion Function({
      Value<String> id,
      Value<String> cicloId,
      Value<int> numeroClase,
      Value<DateTime> fecha,
      Value<String> estado,
      Value<bool> asistio,
      Value<bool> esEvaluacion,
      Value<String?> observaciones,
      Value<int> rowid,
    });

class $$ClasesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClasesTableTable> {
  $$ClasesTableTableFilterComposer({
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

  ColumnFilters<String> get cicloId => $composableBuilder(
    column: $table.cicloId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroClase => $composableBuilder(
    column: $table.numeroClase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get asistio => $composableBuilder(
    column: $table.asistio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esEvaluacion => $composableBuilder(
    column: $table.esEvaluacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClasesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClasesTableTable> {
  $$ClasesTableTableOrderingComposer({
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

  ColumnOrderings<String> get cicloId => $composableBuilder(
    column: $table.cicloId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroClase => $composableBuilder(
    column: $table.numeroClase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get asistio => $composableBuilder(
    column: $table.asistio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esEvaluacion => $composableBuilder(
    column: $table.esEvaluacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClasesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClasesTableTable> {
  $$ClasesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cicloId =>
      $composableBuilder(column: $table.cicloId, builder: (column) => column);

  GeneratedColumn<int> get numeroClase => $composableBuilder(
    column: $table.numeroClase,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get asistio =>
      $composableBuilder(column: $table.asistio, builder: (column) => column);

  GeneratedColumn<bool> get esEvaluacion => $composableBuilder(
    column: $table.esEvaluacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observaciones => $composableBuilder(
    column: $table.observaciones,
    builder: (column) => column,
  );
}

class $$ClasesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClasesTableTable,
          ClasesTableData,
          $$ClasesTableTableFilterComposer,
          $$ClasesTableTableOrderingComposer,
          $$ClasesTableTableAnnotationComposer,
          $$ClasesTableTableCreateCompanionBuilder,
          $$ClasesTableTableUpdateCompanionBuilder,
          (
            ClasesTableData,
            BaseReferences<_$AppDatabase, $ClasesTableTable, ClasesTableData>,
          ),
          ClasesTableData,
          PrefetchHooks Function()
        > {
  $$ClasesTableTableTableManager(_$AppDatabase db, $ClasesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClasesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClasesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClasesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cicloId = const Value.absent(),
                Value<int> numeroClase = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<bool> asistio = const Value.absent(),
                Value<bool> esEvaluacion = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClasesTableCompanion(
                id: id,
                cicloId: cicloId,
                numeroClase: numeroClase,
                fecha: fecha,
                estado: estado,
                asistio: asistio,
                esEvaluacion: esEvaluacion,
                observaciones: observaciones,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cicloId,
                required int numeroClase,
                required DateTime fecha,
                Value<String> estado = const Value.absent(),
                Value<bool> asistio = const Value.absent(),
                Value<bool> esEvaluacion = const Value.absent(),
                Value<String?> observaciones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClasesTableCompanion.insert(
                id: id,
                cicloId: cicloId,
                numeroClase: numeroClase,
                fecha: fecha,
                estado: estado,
                asistio: asistio,
                esEvaluacion: esEvaluacion,
                observaciones: observaciones,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClasesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClasesTableTable,
      ClasesTableData,
      $$ClasesTableTableFilterComposer,
      $$ClasesTableTableOrderingComposer,
      $$ClasesTableTableAnnotationComposer,
      $$ClasesTableTableCreateCompanionBuilder,
      $$ClasesTableTableUpdateCompanionBuilder,
      (
        ClasesTableData,
        BaseReferences<_$AppDatabase, $ClasesTableTable, ClasesTableData>,
      ),
      ClasesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CursosTableTableTableManager get cursosTable =>
      $$CursosTableTableTableManager(_db, _db.cursosTable);
  $$CiclosTableTableTableManager get ciclosTable =>
      $$CiclosTableTableTableManager(_db, _db.ciclosTable);
  $$ClasesTableTableTableManager get clasesTable =>
      $$ClasesTableTableTableManager(_db, _db.clasesTable);
}
