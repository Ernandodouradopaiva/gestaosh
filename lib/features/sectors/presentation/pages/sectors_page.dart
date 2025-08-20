import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/sector_model.dart';
import 'package:gestaosh/features/sectors/domain/entities/sector_state.dart';
import 'package:gestaosh/features/sectors/presentation/cubit/sector_cubit.dart';
import 'package:gestaosh/features/sectors/presentation/widgets/sector_card.dart';
import 'package:gestaosh/features/sectors/presentation/widgets/custom_button.dart';

class SectorsPage extends StatefulWidget {
  const SectorsPage({super.key});

  @override
  State<SectorsPage> createState() => _SectorsPageState();
}

class _SectorsPageState extends State<SectorsPage> {
  @override
  void initState() {
    super.initState();
    context.read<SectorCubit>().loadSectors();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Gerenciar Setores'),
        actions: [
          IconButton(
            onPressed: () => context.go('/sectors/create'),
            icon: const Icon(Icons.add),
            tooltip: 'Adicionar Setor',
          ),
        ],
      ),
      body: BlocConsumer<SectorCubit, SectorState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.green,
                ),
              );
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Erro: $message'),
                  backgroundColor: Colors.red,
                ),
              );
            },
          );
        },
        builder: (context, state) => state.when(
          initial: () => const _LoadingWidget(),
          loading: () => const _LoadingWidget(),
          loaded: (sectors) => _SectorsList(sectors: sectors),
          error: (message) => _ErrorWidget(message: message),
          success: (_) => const _LoadingWidget(),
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

class _SectorsList extends StatelessWidget {
  const _SectorsList({required this.sectors});

  final List<SectorModel> sectors;

  @override
  Widget build(BuildContext context) {
    if (sectors.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.location_city_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              'Nenhum setor encontrado',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Clique no botão + para adicionar um novo setor',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            CustomButton(
              onPressed: () => context.go('/sectors/create'),
              child: const Text('Adicionar Setor'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await context.read<SectorCubit>().loadSectors();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sectors.length,
        itemBuilder: (context, index) {
          final sector = sectors[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SectorCard(sector: sector),
          );
        },
      ),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  const _ErrorWidget({required this.message});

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
              'Erro ao carregar setores',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.red,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            CustomButton(
              onPressed: () {
                context.read<SectorCubit>().loadSectors();
              },
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      ),
    );
}
