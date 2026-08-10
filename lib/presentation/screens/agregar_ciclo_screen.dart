import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hagale/domain/entities/ciclo.dart';
import 'package:hagale/presentation/providers/ciclos_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:uuid/uuid.dart';

class AgregarCicloScreen extends  ConsumerStatefulWidget{

  final String cursoId;
  final String nombreCurso;
  const AgregarCicloScreen({
    super.key,
    required this.cursoId,
    required this.nombreCurso,
    });

  @override
  ConsumerState<AgregarCicloScreen> createState()=> _AgregarCicloScreenState();
  
} 

class  _AgregarCicloScreenState extends ConsumerState<AgregarCicloScreen>{
  final _numeroCicloController = TextEditingController();
  final _anioController = TextEditingController();
  final _totalClasesController = TextEditingController();
  TimeOfDay? _horaInicio;
  TimeOfDay? _horaFin;

  List<DiaSemana> _diasSeleccionados = [];
  DateTime? _fechaInicio;
  final _claseEvaluacionController = TextEditingController();



  bool _guardando = false;
  
  @override
  void dispose(){
    _numeroCicloController.dispose();
    _anioController.dispose();
    _totalClasesController.dispose();
    _claseEvaluacionController.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha({required bool esInicio}) async{
    final fecha = await showDatePicker(
      context: context, 
      firstDate: DateTime(2020), 
      lastDate: DateTime(2100));
    if(fecha !=null){
      setState((){
        if(esInicio){
          _fechaInicio = fecha;
        }else{
          fecha;
        }
      });
    }
  }
  
  Future<void> _elegirHora({required bool esInicio}) async{
    final hora = await showTimePicker(
      context: context, 
      initialTime: TimeOfDay.now(),
      );

      if(hora!= null){
        setState(() {
          if(esInicio){
            _horaInicio=hora;
          }else{
            _horaFin=hora;
          }
        });
      }
  }

  String _formatearHora(TimeOfDay hora){
    final horas = hora.hour.toString().padLeft(2,'0');
    final minutos = hora.minute.toString().padLeft(2,'0');
    return '$horas:$minutos';
  }

  Future <void> _guardarCiclo() async{
    if(_numeroCicloController.text.trim().isEmpty ||
    _anioController.text.trim().isEmpty||
    _horaInicio ==  null||
    _horaFin == null ||
      _fechaInicio == null || 
      _diasSeleccionados.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content:Text('Completa los datos antes de guardar!')),
      );
      return;
    }

    final numeroCiclo = int.tryParse(_numeroCicloController.text.trim());
    final anio = int.tryParse(_anioController.text.trim());
    final totalClases = int.tryParse(_totalClasesController.text.trim());
    final claseEvaluacion = int.tryParse(_claseEvaluacionController.text.trim());

    if(numeroCiclo == null || anio == null || totalClases== null || claseEvaluacion==null){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Numero de ciclo, año y clases debe ser numero entero')),
      );
      return;
    }

    setState(()=>_guardando= true);

    try{

    final nuevoCiclo = Ciclo(
      id: const Uuid().v4(),
      cursoId: widget.cursoId,
      profesorId:'p1',
      numeroCiclo:numeroCiclo,
      anio : anio,
      totalClases: totalClases,
      diasClase: _diasSeleccionados,
      horaInicio: _formatearHora(_horaInicio!),
      horaFin: _formatearHora(_horaFin!),
      fechaInicio: _fechaInicio!,
      fechaFin: _fechaInicio!,
    );

    await ref 
      .read(ciclosPorCursoProvider(widget.cursoId).notifier)
      .crearCicloConClases(ciclo: nuevoCiclo, numeroClaseEvaluacion: claseEvaluacion);
    
    if(mounted) Navigator.of(context).pop();
    
    }catch(e,stackTrace){
      debugPrint('Error al guardar ciclo:$e');
      debugPrint('$stackTrace');
      // if(mounted){
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(content: Text('El error al guardar: $e')),
      //     );
      
    }finally{
      if(mounted) setState(()=>_guardando = false);
    }
    
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title:Text('Nuevo ciclo - ${widget.nombreCurso}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ShadInput(
            controller:_numeroCicloController,
            placeholder:const Text('Numero de ciclo') ,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12,),
          ShadInput(
            controller:_anioController,
            placeholder: const Text('Año'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          ShadInput(
            controller: _totalClasesController,
            placeholder: const Text('Cantidad de clases (ej: 8)'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12,),
          ListTile(
            title:Text(_horaInicio==null
            ? 'Elegir Hora inicio'
            : 'Hora inicio: ${_formatearHora(_horaInicio!)}'),
            trailing: const Icon(Icons.access_time),
            onTap:()=> _elegirHora(esInicio:true),
          ),
          const SizedBox(height: 12,),
          ListTile(
            title:Text(_horaFin==null
            ? 'Elegir Hora Fin'
            : 'Hora Fin: ${_formatearHora(_horaFin!)}'),
            trailing: const Icon(Icons.access_time),
            onTap:()=> _elegirHora(esInicio:false),
          ),
          const SizedBox(height: 12,),
          ListTile(
            title: Text(_fechaInicio == null ? 
              'Elegir fecha inicio': 
              'Inicio: ${_fechaInicio!.day}/${_fechaInicio!.month}/${_fechaInicio!.year}'),
            trailing: const Icon(Icons.calendar_today),
            onTap: ()=> _elegirFecha(esInicio: true),
            ),
          const SizedBox(height: 12,),
          ShadInput(
            controller: _claseEvaluacionController,
            placeholder: const Text('¿En que clase es la evaluacion? (ej.6)'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20,),
          Text('Dias de clase', style: ShadTheme.of(context).textTheme.h4,),
          ...DiaSemana.values.map(
            (dia)=> CheckboxListTile(
              title:Text(dia.name),
              value: _diasSeleccionados.contains(dia),
              onChanged:(marcado){
                setState(() {
                  if(marcado == true){
                    _diasSeleccionados.add(dia);
                  }else{
                    _diasSeleccionados.remove(dia);
                  }
                });
              }

            ),
          ),
          const SizedBox(height: 24,),
          ShadButton(
            onPressed: _guardando ? null : _guardarCiclo,
            child: Text(_guardando ? 'Guardando...':'Guardar Ciclo'),
          )
        ],
      ),
    );
  }


    
  }