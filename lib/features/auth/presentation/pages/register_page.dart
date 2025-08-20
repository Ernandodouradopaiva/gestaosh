import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/core/router/app_router.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:gestaosh/features/auth/domain/entities/auth_state.dart';
import 'package:gestaosh/features/auth/presentation/widgets/auth_header.dart';
import 'package:gestaosh/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:gestaosh/features/auth/presentation/widgets/custom_button.dart';

class RegisterPage extends HookWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = useTextEditingController();
    final TextEditingController emailController = useTextEditingController();
    final TextEditingController passwordController = useTextEditingController();
    final TextEditingController confirmPasswordController = useTextEditingController();
    final GlobalKey<FormState> formKey = useMemoized(GlobalKey<FormState>.new);
    final ValueNotifier<bool> isLoading = useState(false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              const Expanded(
                flex: 1,
                child: AuthHeader(
                  title: 'Criar conta',
                  subtitle: 'Preencha os dados para se cadastrar',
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
                                     child: BlocBuilder<AuthCubit, AuthState>(
                     builder: (BuildContext context, AuthState state) {
                       final bool isStateLoading = state.maybeWhen(
                         loading: () => true,
                         orElse: () => false,
                       );
                       // Usar WidgetsBinding.instance.addPostFrameCallback para evitar setState durante build
                       WidgetsBinding.instance.addPostFrameCallback((_) {
                         if (isStateLoading != isLoading.value) {
                           isLoading.value = isStateLoading;
                         }
                       });

                      return Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            CustomTextField(
                              controller: nameController,
                              labelText: 'Nome completo',
                              hintText: 'Digite seu nome completo',
                              textInputAction: TextInputAction.next,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return 'Por favor, digite seu nome';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            CustomTextField(
                              controller: emailController,
                              labelText: 'Email',
                              hintText: 'Digite seu email',
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              textCapitalization: TextCapitalization.none,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return 'Por favor, digite seu email';
                                }
                                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                    .hasMatch(value)) {
                                  return 'Por favor, digite um email válido';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            CustomTextField(
                              controller: passwordController,
                              labelText: 'Senha',
                              hintText: 'Digite sua senha',
                              obscureText: true,
                              textInputAction: TextInputAction.next,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return 'Por favor, digite sua senha';
                                }
                                if (value.length < 6) {
                                  return 'A senha deve ter pelo menos 6 caracteres';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            CustomTextField(
                              controller: confirmPasswordController,
                              labelText: 'Confirmar senha',
                              hintText: 'Confirme sua senha',
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                              validator: (String? value) {
                                if (value == null || value.isEmpty) {
                                  return 'Por favor, confirme sua senha';
                                }
                                if (value != passwordController.text) {
                                  return 'As senhas não coincidem';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),
                            CustomButton(
                              onPressed: isLoading.value
                                  ? null
                                  : () {
                                      if (formKey.currentState!.validate()) {
                                        context
                                            .read<AuthCubit>()
                                            .signUpWithEmailAndPassword(
                                              emailController.text.trim(),
                                              passwordController.text,
                                              nameController.text.trim(),
                                            );
                                      }
                                    },
                              child: isLoading.value
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : const Text('Cadastrar'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildLoginLink(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginLink(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Text(
        'Já tem uma conta? ',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      TextButton(
        onPressed: () => context.go(AppRouter.loginRoute),
        child: const Text('Faça login'),
      ),
    ],
  );
}
