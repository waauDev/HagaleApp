import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hagale/presentation/providers/cursos_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';


class CursosListScreen extends ConsumerWidget{
  const CursosListScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final cursosAsync = ref.watch(cursosProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Cursos')),
      body: cursosAsync.when(
        loading: () => const Center(child:CircularProgressIndicator()),
        error: (error, stack)=> Center(child: Text('Error: $error'),),
        data: (cursos)=> ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cursos.length,
          itemBuilder: (context, index){
            final curso = cursos[index];
            return Padding(
              padding: const EdgeInsets.only(bottom:12),
              child:GestureDetector(
                onTap: ()=> context.push('cursos/${curso.id}?nombre=${curso.nombre}'),  
                child: ShadCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(curso.nombre, style: ShadTheme.of(context).textTheme.h4),
                        const SizedBox(height: 4,),
                        Text(
                          'Nivel actual:${curso.nivelActual}',
                          style: ShadTheme.of(context).textTheme.muted,
                        )

                      ],
                    ),
                    ),
                ),
              )
              );
          },
        )
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/cursos/nuevo'),
          child: const Icon(Icons.add),
        ),
    );
    
  }
  

}