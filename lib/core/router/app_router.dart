import 'package:go_router/go_router.dart';
import 'package:hagale/presentation/screens/agregar_curso_screen.dart';
import 'package:hagale/presentation/screens/cursos_list_screen.dart';
import 'package:hagale/presentation/screens/welcome_screen.dart';



final appRouter = GoRouter(
  initialLocation:'/',
  routes: [
    GoRoute(
      path:'/',
      builder: (context, state)=> const WelcomeScreen(),
    ),
    GoRoute(
      path:'/cursos',
      builder: (context, state)=>const CursosListScreen()
      ),
    GoRoute(
      path: '/cursos/nuevo',
      builder: (context,state)=> const AgregarCursoScreen())
  ]
);
