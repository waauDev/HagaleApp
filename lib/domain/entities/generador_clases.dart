
import 'package:hagale/domain/entities/ciclo.dart';

const Map<DiaSemana, int> _mapaDiasADateTime = {
  DiaSemana.lunes : DateTime.monday,
  DiaSemana.martes : DateTime.tuesday,
  DiaSemana.miercoles : DateTime.wednesday,
  DiaSemana.jueves : DateTime.thursday,
  DiaSemana.viernes : DateTime.friday,
  DiaSemana.sabado : DateTime.saturday,
  DiaSemana.domingo : DateTime.sunday,
};

List<DateTime> generarFechasClases({
  required DateTime fechaInicio,
  required List<DiaSemana> diasClase,
  required int totalClases
}){

  final weekDayValidos = diasClase.map((d)=> _mapaDiasADateTime[d]!).toSet();

  final fechas = <DateTime>[];
  var fechaActual = DateTime(fechaInicio.year, fechaInicio.month, fechaInicio.day);

  while(fechas.length < totalClases){
    if(weekDayValidos.contains(fechaActual.weekday)){
      fechas.add(fechaActual);
    }

    fechaActual = fechaActual.add(const Duration(days: 1));
  }

  return fechas;
}