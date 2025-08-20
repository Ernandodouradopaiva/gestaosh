import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/router/app_router.dart';
import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:gestaosh/features/auth/domain/entities/auth_state.dart';
import 'package:gestaosh/features/auth/presentation/widgets/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('GestãoSH'),
        actions: [
          IconButton(
            onPressed: () => context.go(AppRouter.profileRoute),
            icon: const Icon(Icons.person),
          ),
        ],
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (BuildContext context, AuthState state) => state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          authenticated: (UserModel user) => _AuthenticatedContent(user: user),
          unauthenticated: () => const _UnauthenticatedContent(),
          error: (String message) => _ErrorContent(message: message),
        ),
      ),
    );
}

class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) => const Center(
      child: CircularProgressIndicator(),
    );
}

class _AuthenticatedContent extends StatelessWidget {
  const _AuthenticatedContent({required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bem-vindo, ${user.name}!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                                 _buildMenuCard(
                   context,
                   'Células',
                   Icons.group,
                   Colors.blue,
                   () {
                     context.go('/cells');
                   },
                 ),
                                 _buildMenuCard(
                   context,
                   'Setores',
                   Icons.location_city,
                   Colors.green,
                   () {
                     context.go('/sectors');
                   },
                 ),
                _buildMenuCard(
                  context,
                  'Configurações',
                  Icons.settings,
                  Colors.orange,
                  () {
                    context.go(AppRouter.profileRoute);
                  },
                ),
                _buildMenuCard(
                  context,
                  'Sobre',
                  Icons.info,
                  Colors.purple,
                  () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'GestãoSH',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(
                        Icons.group,
                        size: 48,
                        color: Colors.blue,
                      ),
                      children: [
                        const Text(
                          'Sistema de gestão de células e setores para organizações.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CustomButton(
            onPressed: () {
              context.read<AuthCubit>().signOut();
            },
            child: const Text('Sair'),
          ),
        ],
      ),
    );

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) => Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
}

class _UnauthenticatedContent extends StatelessWidget {
  const _UnauthenticatedContent();

  @override
  Widget build(BuildContext context) => Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.lock_outline,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            'Você precisa fazer login',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Para acessar o sistema',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          CustomButton(
            onPressed: () => context.go(AppRouter.loginRoute),
            child: const Text('Fazer Login'),
          ),
        ],
      ),
    );
}

class _ErrorContent extends StatelessWidget {
  const _ErrorContent({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Erro',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableText.rich(
              TextSpan(
                text: message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.red,
                    ),
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              onPressed: () => context.go(AppRouter.loginRoute),
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      ),
    );
}
