class Encuesta {
  final String id;
  final String cicloId;
  final String profesorId;
  final int estrellasProfesor;
  final String? comentarioProfesor;
  final int? estrellasCurso;
  final String? comentarioCurso;

  const Encuesta({
    required this.id,
    required this.cicloId,
    required this.profesorId,
    required this.estrellasProfesor,
    this.comentarioProfesor,
    this.estrellasCurso,
    this.comentarioCurso,
  });
}