import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class CursosTable extends Table {
  TextColumn get id => text()();
  TextColumn get usuarioId => text()();
  TextColumn get nombre => text()();
  TextColumn get categoria => text()();
  TextColumn get nivelActual => text()();
  TextColumn get descripcion => text().nullable()();
  TextColumn get estado => text().withDefault(const Constant('activo'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CursosTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_abrirConexion());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'hagale.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}