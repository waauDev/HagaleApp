class Profesor {

  final String id;
  final String nombre;
  final double? calificacionPromedio;

  const Profesor({
    required this.id, 
    required this.nombre, 
    this.calificacionPromedio});

}