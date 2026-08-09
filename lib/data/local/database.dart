
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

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
  AppDatabase() : super(_conectarConDriftFlutter());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _conectarConDriftFlutter(){
    return driftDatabase(
      name:'hagale_db',
      web:DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'), 
        driftWorker: Uri.parse('driftworker.js'), 
      ),
    );
  }
}

