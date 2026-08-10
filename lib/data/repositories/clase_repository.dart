import 'package:drift/drift.dart';
import 'package:hagale/data/local/database.dart';
import 'package:hagale/domain/entities/clase.dart';

class ClaseRepository {
  final AppDatabase db;

  ClaseRepository(this.db);

  Clase _mapFilaAClase(ClasesTableData fila){
    return Clase(
      id:fila.id, 
      cicloId: fila.cicloId, 
      numeroClase: fila.numeroClase, 
      fecha: fila.fecha,
      estado: EstadoClase.values.byName(fila.estado),
      asistio: fila.asistio,
      esEvaluacion: fila.esEvaluacion,
      observaciones: fila.observaciones,
    );
  }

  Future<List<Clase>> obtenerClasesPorCiclo(string cicloId) async{
    final query = db.select(db.clasesTable)
      ..where((tabla)=> tabla.cicloId.equals(cicloId))
      ..orderBy([(tabla)=> OrderingTerm.asc(tabla.numeroClase)]);

    final filas = await query.get();
    return filas.map(_mapFilaAClase).toList();
  }

  Future<void> agregarClases(List<Clase> clases) async{
    await db.batch((batch){
      batch.insertAll(
        db.clasesTable,
        clases.map(
          (c)=> ClasesTableCompanion.insert(
              id:c.id,
              cicloId: c.cicloId,
              numeroClase: c.numeroClase,
              fecha: c.fecha,
              estado: Value(c.estado.name),
              asistio: Value(c.asistio),
              esEvaluacion: Value(c.esEvaluacion),
              observaciones: Value(c.observaciones),
          )
      )
      );
    });
  }

}