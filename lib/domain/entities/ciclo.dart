enum DiaSemana {lunes, martes, miercoles, jueves, viernes, sabado, domingo}

class Ciclo {
  final String id;
  final String cursoId;
  final String profesorId;
  final int numeroCiclo;
  final int anio;
  final int totalClases;
  final List<DiaSemana> diasClase;
  final String horaInicio;
  final String horaFin;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String? lugar;

  const Ciclo({
    required this.id, 
    required this.cursoId, 
    required this.profesorId, 
    required this.numeroCiclo, 
    required this.anio, 
    required this.totalClases, 
    required this.diasClase, 
    required this.horaInicio, 
    required this.horaFin, 
    required this.fechaInicio, 
    required this.fechaFin, 
    this.lugar,
  });


}