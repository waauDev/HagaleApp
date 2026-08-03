import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main(){
  runApp(const HagaleApp());

}

class HagaleApp extends StatelessWidget{
  const HagaleApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return ShadApp(
      title: 'Hágale',
      theme: ShadThemeData(
        colorScheme: const ShadZincColorScheme.light(),
        brightness: Brightness.light,
      ),
      home:const WelcomeScreen(),

      );
    
  }
}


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

