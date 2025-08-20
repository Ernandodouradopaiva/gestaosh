import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestaosh/core/router/app_router.dart';
import 'package:gestaosh/core/theme/app_theme.dart';
import 'package:gestaosh/core/bloc/bloc_observer.dart';
import 'package:gestaosh/features/auth/data/repositories/auth_repository_mock.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:gestaosh/features/cells/data/repositories/cell_repository_mock.dart';
import 'package:gestaosh/features/cells/presentation/cubit/cell_cubit.dart';
import 'package:gestaosh/features/sectors/data/repositories/sector_repository_mock.dart';
import 'package:gestaosh/features/sectors/presentation/cubit/sector_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar BlocObserver para debugging
  Bloc.observer = AppBlocObserver();
  
  runApp(const GestaoApp());
}

class GestaoApp extends StatelessWidget {
  const GestaoApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(AuthRepositoryMock()),
        ),
        BlocProvider<CellCubit>(
          create: (context) => CellCubit(CellRepositoryMock()),
        ),
        BlocProvider<SectorCubit>(
          create: (context) => SectorCubit(SectorRepositoryMock()),
        ),
      ],
      child: MaterialApp.router(
        title: 'GestãoSH',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
}
