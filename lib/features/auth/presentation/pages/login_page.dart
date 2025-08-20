import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/core/router/app_router.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:gestaosh/features/auth/domain/entities/auth_state.dart';
import 'package:gestaosh/features/auth/presentation/widgets/login_form.dart';
import 'package:gestaosh/features/auth/presentation/widgets/auth_header.dart';

class LoginPage extends HookWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    useEffect(() => () {}, const <Object?>[]);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              const Expanded(
                flex: 1,
                child: AuthHeader(
                  title: 'Bem-vindo de volta',
                  subtitle: 'Faça login para continuar',
                ),
              ),
              Expanded(
                flex: 2,
                child: BlocListener<AuthCubit, AuthState>(
                  listener: (BuildContext context, AuthState state) {
                    state.whenOrNull(
                      authenticated: (UserModel _) => context.go(AppRouter.homeRoute),
                      error: (String message) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: SelectableText.rich(
                              TextSpan(
                                text: 'Erro: ',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                children: <InlineSpan>[
                                  TextSpan(
                                    text: message,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                    );
                  },
                  child: const LoginForm(),
                ),
              ),
              const SizedBox(height: 16),
              _buildRegisterLink(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterLink(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Text(
        'Não tem uma conta? ',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      TextButton(
        onPressed: () => context.go(AppRouter.registerRoute),
          child: const Text('Cadastre-se'),
        ),
    ],
  );
}
