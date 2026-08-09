import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/curso.dart';
import '../../data/local/database.dart';
import '../../data/repositories/curso_repository.dart';

part 'cursos_provider.g.dart';

final _db = AppDatabase();
final _repo = CursoRepository(_db);


@Riverpod(keepAlive:true)
class CursosNotifier extends _$CursosNotifier {
  @override
  Future <List<Curso>> build() async{
    return _repo.obtenerCursos();
  }

  Future <void> agregarCurso(Curso curso) async{
    await _repo.agregarCurso(curso);
    ref.invalidateSelf();
    await future;
  }

}