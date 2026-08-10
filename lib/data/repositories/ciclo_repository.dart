
import 'package:drift/drift.dart';
import 'package:hagale/data/local/database.dart';
import 'package:hagale/domain/entities/ciclo.dart';
import 'package:hagale/domain/entities/clase.dart';
import 'package:hagale/domain/entities/generador_clases.dart';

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

  Future<void>crearCicloConClases({
    required Ciclo ciclo,
    required int numeroClaseEvaluacion,
  })async{

    final fechas = generarFechasClases(
      fechaInicio: ciclo.fechaInicio, 
      diasClase: ciclo.diasClase, 
      totalClases: ciclo.totalClases
      );
    
    final cicloConFechaFinCalculada = Ciclo(
      id: ciclo.id, 
      cursoId: ciclo.cursoId, 
      profesorId: ciclo.profesorId, 
      numeroCiclo: ciclo.numeroCiclo, 
      anio: ciclo.anio, 
      totalClases: ciclo.totalClases, 
      diasClase: ciclo.diasClase, 
      horaInicio: ciclo.horaInicio, 
      horaFin: ciclo.horaFin, 
      fechaInicio: ciclo.fechaInicio, 
      fechaFin: fechas.last,
      lugar: ciclo.lugar
      );

      final clases = List.generate(fechas.length,(i){
        final numero = i+1;
        return Clase(
        id: '${ciclo.id}-clase-$numero', 
        cicloId: ciclo.id,
        numeroClase: numero,
        fecha: fechas[i],
        esEvaluacion: numero == numeroClaseEvaluacion,
        );
      });

      await db.transaction(() async{
        await db.into(db.ciclosTable).insert(
          CiclosTableCompanion.insert(
            id: cicloConFechaFinCalculada.id, 
            cursoId: cicloConFechaFinCalculada.cursoId, 
            profesorId: cicloConFechaFinCalculada.profesorId, 
            numeroCiclo: cicloConFechaFinCalculada.numeroCiclo, 
            anio: cicloConFechaFinCalculada.anio, 
            totalClases: cicloConFechaFinCalculada.totalClases, 
            diasClase: cicloConFechaFinCalculada.diasClase.map((d)=>d.name).join(','), 
            horaInicio: cicloConFechaFinCalculada.horaInicio, 
            horaFin: cicloConFechaFinCalculada.horaFin, 
            fechaInicio: cicloConFechaFinCalculada.fechaInicio, 
            fechaFin: cicloConFechaFinCalculada.fechaFin,
            lugar: Value(cicloConFechaFinCalculada.lugar),
            )
        );

        await db.batch((batch){
          batch.insertAll(
            db.clasesTable,
            clases.map(
              (c) => ClasesTableCompanion.insert(
                id: c.id,
                cicloId:c.cicloId,
                numeroClase: c.numeroClase,
                fecha: c.fecha,
                esEvaluacion: Value(c.esEvaluacion),
              ),
            ),

          );
        });
      });
  }
}