enum ResultadoEvaluacion{ aprobo, repite}


class Evaluacion {
  final String id;
  final String cicloId;
  final String claseId;
  final ResultadoEvaluacion resultado;
  final String? comentario;
  final String? nivelResultante;

  const Evaluacion({
    required this.id, 
    required this.cicloId, 
    required this.claseId, 
    required this.resultado, 
    this.comentario, 
    this.nivelResultante


  });
}