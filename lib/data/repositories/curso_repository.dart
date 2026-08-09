import 'package:drift/drift.dart';
import '../local/database.dart';
import '../../domain/entities/curso.dart';

class CursoRepository {
  final AppDatabase db;

  CursoRepository(this.db);

  Curso _mapFilaCurso(CursosTableData fila){
    return Curso(
      id: fila.id, 
      usuarioId: fila.usuarioId, 
      nombre: fila.nombre, 
      categoria: fila.categoria, 
      nivelActual: fila.nivelActual,
      descripcion: fila.descripcion,
      estado: EstadoCurso.values.byName(fila.estado));
  }

  Future<List<Curso>>obtenerCursos () async {
    final filas = await db.select(db.cursosTable).get();
    return filas.map(_mapFilaCurso).toList();
  }

  Future<void> agregarCurso(Curso curso) async{
    await db.into(db.cursosTable).insert(
      CursosTableCompanion.insert(
        id: curso.id, 
        usuarioId: curso.usuarioId, 
        nombre: curso.nombre, 
        categoria: curso.categoria, 
        nivelActual: curso.nivelActual,
        descripcion: Value(curso.descripcion),
        estado: Value(curso.estado.name)
        ),
    );
  }

}
