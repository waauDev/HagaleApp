enum EstadoClase {pendiente, realizada, cancelada}

class Clase {
  final String id;
  final String cicloId;
  final int numeroClase;
  final DateTime fecha;
  final EstadoClase estado;
  final bool asistio;
  final bool esEvaluacion;
  final String? observaciones;

  const Clase( {
    required this.id, 
    required this.cicloId, 
    required this.numeroClase, 
    required this.fecha, 
    this.estado = EstadoClase.pendiente, 
    this.asistio = false, 
    this.esEvaluacion = false, 
    this.observaciones});
}