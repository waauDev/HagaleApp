

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hagale/domain/entities/curso.dart';
import 'package:hagale/presentation/providers/cursos_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:uuid/uuid.dart';

class AgregarCursoScreen extends ConsumerStatefulWidget{
  const AgregarCursoScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState()=> _AgregarCursoScreenState();
}

class _AgregarCursoScreenState extends ConsumerState<AgregarCursoScreen>{
  final _nombreController = TextEditingController();
  final _categoriaController = TextEditingController();
  final _nivelController = TextEditingController();

  bool _guardando = false;

  @override
  void dispose(){
    _nombreController.dispose();
    _categoriaController.dispose();
    _nivelController.dispose();
    super.dispose();
  }

  Future <void> _guardarCurso() async{
    if(_nombreController.text.trim().isEmpty) return;

    setState(()=> _guardando=true);

    final nuevoCurso = Curso(
      id: const Uuid().v4(),
      usuarioId:'u1',
      nombre:_nombreController.text.trim(),
      categoria: _categoriaController.text.trim(),
      nivelActual: _nivelController.text.trim(),
    );

    await ref.read(cursosProvider.notifier).agregarCurso(nuevoCurso);

    if(mounted) context.pop();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Curso'),),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ShadInput(
              controller:_nombreController,
              placeholder: const Text('Nombre del curso')
            ), 
            const SizedBox(height: 12,),
            ShadInput(
              controller: _categoriaController,
              placeholder: const Text('Categoría'),),
            const SizedBox(height: 12,),
            ShadInput(
              controller: _nivelController,
              placeholder: const Text('Nivel Actual'),),
            const SizedBox(height: 24,),
            ShadButton(
              onPressed: _guardando ? null :_guardarCurso,
              child: Text(_guardando ? 'Guardando...': 'Guardar Curso')
            ),
          ],
        ),

        
        ),
    );
  }
}