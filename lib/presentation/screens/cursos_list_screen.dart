import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hagale/presentation/providers/cursos_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';


class CursosListScreen extends ConsumerWidget{
  const CursosListScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cursos = ref.watch(cursosNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Cursos')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cursos.length,
        itemBuilder: (context, index){
          final curso = cursos[index];
          return Padding(
            padding:  const EdgeInsets.only(bottom: 12),
            child: ShadCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      curso.nombre,
                      style: ShadTheme.of(context).textTheme.h4,
                      ),

                      const SizedBox(height: 4),
                      Text(
                        'Nivel Actual: ${curso.nivelActual}',
                        style: ShadTheme.of(context).textTheme.muted,

                      ),

                  ],
                ),

              ),
            ),
            


          );
        },
      )
    );
    
  }
  

}