import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/cell_model.dart';
import 'package:gestaosh/features/cells/domain/entities/cell_state.dart';
import 'package:gestaosh/features/cells/presentation/cubit/cell_cubit.dart';
import 'package:gestaosh/features/cells/presentation/widgets/cell_card.dart';
import 'package:gestaosh/features/cells/presentation/widgets/custom_button.dart';

class CellsPage extends StatefulWidget {
  const CellsPage({super.key});

  @override
  State<CellsPage> createState() => _CellsPageState();
}

class _CellsPageState extends State<CellsPage> {
  @override
  void initState() {
    super.initState();
    context.read<CellCubit>().loadCells();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Gerenciar Células'),
        actions: <Widget>[
          IconButton(
            onPressed: () => context.go('/cells/create'),
            icon: const Icon(Icons.add),
            tooltip: 'Adicionar Célula',
          ),
        ],
      ),
      body: BlocConsumer<CellCubit, CellState>(
        listener: (BuildContext context, CellState state) {
          state.whenOrNull(
            success: (String message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.green,
                ),
              );
            },
            error: (String message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Erro: $message'),
                  backgroundColor: Colors.red,
                ),
              );
            },
          );
        },
        builder: (BuildContext context, CellState state) => state.when(
            initial: () => const _LoadingWidget(),
            loading: () => const _LoadingWidget(),
            loaded: (List<CellModel> cells) => _CellsList(cells: cells),
            error: (String message) => _ErrorWidget(message: message),
            success: (String _) => const _LoadingWidget(),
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

class _CellsList extends StatelessWidget {
  const _CellsList({required this.cells});

  final List<CellModel> cells;

  @override
  Widget build(BuildContext context) {
    if (cells.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.group_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              'Nenhuma célula encontrada',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Clique no botão + para adicionar uma nova célula',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            CustomButton(
              onPressed: () => context.go('/cells/create'),
              child: const Text('Adicionar Célula'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => context.read<CellCubit>().loadCells(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cells.length,
        itemBuilder: (BuildContext context, int index) {
          final CellModel cell = cells[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CellCard(cell: cell),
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
          children: <Widget>[
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Erro ao carregar células',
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
                context.read<CellCubit>().loadCells();
              },
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      ),
    );
}
