import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/curso.dart';

part 'cursos_provider.g.dart';

@riverpod
class CursosNotifier extends _$CursosNotifier {
  @override
  List<Curso> build() {
    // Por ahora, datos de ejemplo. Más adelante esto vendrá de un repositorio.
    return [
      const Curso(
        id: '1',
        usuarioId: 'u1',
        nombre: 'Natación',
        categoria: 'Deporte',
        nivelActual: 'Fundamentación',
      ),
    ];
  }

  void agregarCurso(Curso curso) {
    state = [...state, curso];
  }
}