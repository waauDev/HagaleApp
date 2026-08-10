
import 'package:hagale/data/local/database.dart';
import 'package:hagale/data/repositories/ciclo_repository.dart';
import 'package:hagale/domain/entities/ciclo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ciclos_provider.g.dart';

final _db = AppDatabase();
final _repo = CicloRepository(_db);

@riverpod
class CiclosPorCurso extends _$CiclosPorCurso {
  @override
  Future<List<Ciclo>> build (String cursoId) async{
    return _repo.obtenerCiclosPorCurso(cursoId);
  }

  Future <void> crearCicloConClases({
    required Ciclo ciclo,
    required int numeroClaseEvaluacion
  })async{
    await _repo.crearCicloConClases(
      ciclo: ciclo, 
      numeroClaseEvaluacion: numeroClaseEvaluacion);
    ref.invalidateSelf();
    await future;
  }
  
  
}