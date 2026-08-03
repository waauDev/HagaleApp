enum TipoNotificacion {evaluacion, 
comentarioEvaluacion,
proximaClase, 
encuesta}

class Recordatorio {
  final String id;
  final String? cicloId;
  final String? claseId;
  final String mensaje;
  final TipoNotificacion tipo;
  final DateTime fechaDisparo;
  final bool fueNotificado;

  const Recordatorio({
    required this.id, 
    this.cicloId, 
    this.claseId, 
    required this.mensaje, 
    required this.tipo, 
    required this.fechaDisparo,
    this.fueNotificado=false});
}