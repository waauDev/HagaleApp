import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hagale/core/router/app_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';


void main(){

  runApp(
    const ProviderScope(
      child: HagaleApp()
      ),
    );
}

class HagaleApp extends StatelessWidget{
  const HagaleApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return ShadApp.router(
      
      title: 'Hágale',
      theme: ShadThemeData(
        colorScheme: const ShadZincColorScheme.light(),
        brightness: Brightness.light,
      ),
      routerConfig:appRouter,
      );
    
  }
}


