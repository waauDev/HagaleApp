class Usuario {
  final String id;
  final String nombre;
  final int? edad;
  final String? genero;
  final double? estatura;
  final double? peso;
  final String? fotoUrl;

  const Usuario({
    required this.id,
    required this.nombre, 
    this.edad, 
    this.genero, 
    this.estatura, 
    this.peso, 
    this.fotoUrl
    });

}