import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/router/app_router.dart';
import 'package:gestaosh/core/models/user_model.dart';
import 'package:gestaosh/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:gestaosh/features/auth/domain/entities/auth_state.dart';
import 'package:gestaosh/features/auth/presentation/widgets/custom_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        leading: IconButton(
          onPressed: () => context.go(AppRouter.homeRoute),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) => state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          authenticated: (UserModel user) => _ProfileContent(user: user),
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

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  user.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  user.email,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _buildProfileSection(context),
          const Spacer(),
          CustomButton(
            onPressed: () {
              context.read<AuthCubit>().signOut();
            },
            child: const Text('Sair da Conta'),
          ),
        ],
      ),
    );

  Widget _buildProfileSection(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Informações da Conta',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        _buildInfoCard(
          context,
          'Nome',
          user.name,
          Icons.person,
        ),
        const SizedBox(height: 12),
        _buildInfoCard(
          context,
          'Email',
          user.email,
          Icons.email,
        ),
        const SizedBox(height: 12),
        _buildInfoCard(
          context,
          'Status',
          user.isEmailVerified ? 'Verificado' : 'Não verificado',
          user.isEmailVerified ? Icons.verified : Icons.warning,
          color: user.isEmailVerified ? Colors.green : Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildInfoCard(
          context,
          'Membro desde',
          _formatDate(user.createdAt),
          Icons.calendar_today,
        ),
      ],
    );

  Widget _buildInfoCard(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    Color? color,
  }) => Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              icon,
              color: color ?? Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  String _formatDate(DateTime date) => '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}

class _UnauthenticatedContent extends StatelessWidget {
  const _UnauthenticatedContent();

  @override
  Widget build(BuildContext context) => Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.person_off,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            'Usuário não autenticado',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Faça login para ver seu perfil',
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
              'Erro ao carregar perfil',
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
              onPressed: () => context.go(AppRouter.homeRoute),
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
}
