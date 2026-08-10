
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hagale/presentation/providers/ciclos_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class CursoDetalleScreen extends ConsumerWidget{

  final String cursoId;
  final String nombreCurso;

  const CursoDetalleScreen({
    super.key,
    required this.cursoId,
    required this.nombreCurso,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref){
    final ciclosAsync = ref.watch(ciclosPorCursoProvider(cursoId));

    return Scaffold(
      appBar: AppBar(title:Text(nombreCurso)),
      body: ciclosAsync.when(
        loading:()=> const Center(child: CircularProgressIndicator(),),
        error: (error, stack) => Center(child: Text('Error:$error'),),
        data: (ciclos)=> ciclos.isEmpty
          ? const Center(child:Text('No hay ciclos registrados'))
          :ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: ciclos.length,
            itemBuilder: (context, index){
              final ciclo = ciclos[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ShadCard(
                  child:Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                    'Ciclo ${ciclo.numeroCiclo} - ${ciclo.anio}',
                    style: ShadTheme.of(context).textTheme.h4,
                    ),
                  ),
                ),
                );
            },
            
            ),

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()=> context.push('/cursos/$cursoId/ciclos/nuevo?nombre=$nombreCurso'),
        child: const Icon(Icons.add)),
        );
  }
}