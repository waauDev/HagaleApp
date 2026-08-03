enum EstadoCurso{activo, pausado, finalizado}

class Curso{
  final String id;
  final String usuarioId;
  final String nombre;
  final String? descripcion;
  final String categoria;
  final String nivelActual;
  final EstadoCurso estado;

  const Curso({
    required this.id, 
    required this.usuarioId, 
    required this.nombre, 
    this.descripcion, 
    required this.categoria, 
    required this.nivelActual, 
    this.estado= EstadoCurso.activo,
  
  });

}