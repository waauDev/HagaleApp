import 'package:flutter/material.dart';
import 'package:hagale/presentation/screens/cursos_list_screen.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class WelcomeScreen extends StatelessWidget{
  const WelcomeScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hágale',
                style:ShadTheme.of(context).textTheme.h1
              ),
              const SizedBox(height: 8,),
              Text(
                'El progreso no se mide por la velocidad \nsino por la constancia.',
                textAlign: TextAlign.center,
                style:ShadTheme.of(context).textTheme.muted,
              ),
              const SizedBox(height: 32),
              ShadButton(
                onPressed: (){
                  debugPrint('boton presionado');
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context)=> const CursosListScreen()),
                  );
                },
                child: const Text("Iniciar"),
              )

            ],
          ),
        )
      ),
    );
  }
}

