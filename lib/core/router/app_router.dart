import 'package:go_router/go_router.dart';
import 'package:hagale/presentation/screens/agregar_ciclo_screen.dart';
import 'package:hagale/presentation/screens/agregar_curso_screen.dart';
import 'package:hagale/presentation/screens/curso_detalle_screen.dart';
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
      builder: (context,state)=> const AgregarCursoScreen()),
    
    GoRoute(
      path:'/cursos/:id',
      builder: (context, state){
        final cursoId = state.pathParameters['id']!;
        final nombreCurso = state.uri.queryParameters['nombre'] ?? '';
        return CursoDetalleScreen(cursoId: cursoId, nombreCurso: nombreCurso);
      }
    ),
    GoRoute(
      path:'/cursos/:id/ciclos/nuevo',
      builder:(context, state){
        final cursoId = state.pathParameters['id']!;
        final nombreCurso= state.uri.queryParameters['nombre']?? '';
        return AgregarCicloScreen(cursoId: cursoId, nombreCurso: nombreCurso);

      }
    )
  ]
);
