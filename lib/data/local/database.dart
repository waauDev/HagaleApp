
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

class CiclosTable extends Table{
  TextColumn get id => text()();
  TextColumn get cursoId => text()();
  TextColumn get profesorId => text()();
  IntColumn get numeroCiclo => integer()();
  IntColumn get anio => integer()();
  IntColumn get totalClases => integer()();
  TextColumn get diasClase => text()();
  TextColumn get horaInicio => text()();
  TextColumn get horaFin => text()();
  DateTimeColumn get fechaInicio => dateTime()();
  DateTimeColumn get fechaFin => dateTime()();
  TextColumn get lugar => text().nullable()();
  
  @override
  Set<Column> get primaryKey =>{id};
}

class ClasesTable extends Table {
  TextColumn get id => text()();
  TextColumn get cicloId => text()();
  IntColumn get numeroClase => integer()();
  DateTimeColumn get fecha => dateTime()();
  TextColumn get estado => text().withDefault(const Constant('pendiente'))();
  BoolColumn get asistio => boolean().withDefault(const Constant(false))();
  BoolColumn get esEvaluacion => boolean().withDefault(const Constant(false))();
  TextColumn get observaciones => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

}

@DriftDatabase(tables: [CursosTable, CiclosTable, ClasesTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_conectarConDriftFlutter());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async{
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async{
      if(from <3){
        await m.createTable(ciclosTable);
      }
    }

  );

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

