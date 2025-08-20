import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/cell_model.dart';

class CellCard extends StatelessWidget {
  const CellCard({
    required this.cell,
    super.key,
  });

  final CellModel cell;

  @override
  Widget build(BuildContext context) => Card(
      elevation: 2,
      child: InkWell(
        onTap: () => context.go('/cells/${cell.id}'),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      cell.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildInfoRow('Formador', cell.formador, Icons.person),
              const SizedBox(height: 4),
              _buildInfoRow('CEV', cell.cev, Icons.badge),
              const SizedBox(height: 4),
              _buildInfoRow('Nível', _getFormativeLevelText(cell.nivelFormativo), Icons.school),
              const SizedBox(height: 4),
              _buildInfoRow('Horário', _getScheduleText(cell.horario), Icons.schedule),
            ],
          ),
        ),
      ),
    );

  Widget _buildInfoRow(String label, String value, IconData icon) => Row(
      children: <Widget>[
        Icon(
          icon,
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );

  String _getFormativeLevelText(FormativeLevel level) => switch (level) {
      FormativeLevel.p1 => 'P1',
      FormativeLevel.p2 => 'P2',
      FormativeLevel.d1 => 'D1',
      FormativeLevel.d2 => 'D2',
      FormativeLevel.t1 => 'T1',
      FormativeLevel.t2 => 'T2',
      FormativeLevel.t3 => 'T3',
      FormativeLevel.t4 => 'T4',
      FormativeLevel.t5 => 'T5',
      FormativeLevel.permanente => 'PERMANENTE',
      FormativeLevel.definitivo => 'DEFINITIVO',
    };

  String _getScheduleText(Schedule schedule) => switch (schedule) {
      Schedule.segSex => 'Seg e Sex',
      Schedule.sabado => 'Sábado',
      Schedule.domingo => 'Domingo',
    };
}
