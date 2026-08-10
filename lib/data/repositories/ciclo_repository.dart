
import 'package:drift/drift.dart';
import 'package:hagale/data/local/database.dart';
import 'package:hagale/domain/entities/ciclo.dart';

class CicloRepository {
  final AppDatabase db;

  CicloRepository(this.db);

  Ciclo _mapFilaACiclo(CiclosTableData fila){
    return Ciclo(
      id: fila.id, 
      cursoId: fila.cursoId, 
      profesorId: fila.profesorId, 
      numeroCiclo: fila.numeroCiclo, 
      anio: fila.anio, 
      totalClases: fila.totalClases, 
      diasClase: fila.diasClase
        .split(',')
        .map((d)=> DiaSemana.values.byName(d))
        .toList(),
      horaInicio: fila.horaInicio, 
      horaFin: fila.horaFin, 
      fechaInicio: fila.fechaInicio, 
      fechaFin: fila.fechaFin,
      lugar: fila.lugar
      );
  }

  Future <List<Ciclo>>obtenerCiclosPorCurso(String cursoId) async{
    final query = db.select(db.ciclosTable)
    ..where((tabla)=> tabla.cursoId.equals(cursoId));

    final filas = await query.get();
    return filas.map(_mapFilaACiclo).toList();
  }

  Future <void> agregarCiclo(Ciclo ciclo) async{
    await db.into(db.ciclosTable).insert(
      CiclosTableCompanion.insert(
        id: ciclo.id,
        cursoId: ciclo.cursoId,
        profesorId: ciclo.profesorId,
        numeroCiclo: ciclo.numeroCiclo,
        anio: ciclo.anio,
        totalClases: ciclo.totalClases,
        diasClase: ciclo.diasClase.map((d)=> d.name).join(','),
        horaInicio: ciclo.horaInicio,
        horaFin: ciclo.horaFin,
        fechaInicio: ciclo.fechaInicio,
        fechaFin: ciclo.fechaFin,
        lugar: Value(ciclo.lugar),

      )
    );
  }

}