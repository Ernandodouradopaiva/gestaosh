import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestaosh/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:gestaosh/features/auth/domain/repositories/auth_repository.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nested/nested.dart';

class DependencyInjection {
  static Widget setup(BuildContext context) {
    // Repositories
    final AuthRepository authRepository = AuthRepositoryImpl();

    // Cubits/Blocs
    final AuthCubit authCubit = AuthCubit(authRepository);

    // MultiBlocProvider setup
    return MultiBlocProvider(
      providers: <SingleChildWidget>[
        BlocProvider<AuthCubit>(
          create: (BuildContext context) => authCubit,
        ),
      ],
      child: const MaterialApp(),
    );
  }
}
