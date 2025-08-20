import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/sector_model.dart';

class SectorCard extends StatelessWidget {
  const SectorCard({
    required this.sector,
    super.key,
  });

  final SectorModel sector;

  @override
  Widget build(BuildContext context) => Card(
      elevation: 2,
      child: InkWell(
        onTap: () => context.go('/sectors/${sector.id}'),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      sector.name,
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
              _buildInfoRow('Logradouro', sector.logradouro, Icons.location_on),
              const SizedBox(height: 4),
              _buildInfoRow('Número', sector.numero, Icons.home),
              if (sector.complemento != null && sector.complemento!.isNotEmpty) ...[
                const SizedBox(height: 4),
                _buildInfoRow('Complemento', sector.complemento!, Icons.info),
              ],
                             const SizedBox(height: 4),
               _buildInfoRow('Bairro', sector.bairro, Icons.location_city),
               const SizedBox(height: 4),
               _buildInfoRow('Cidade', sector.cidade, Icons.location_city),
               const SizedBox(height: 4),
               _buildInfoRow('Estado', sector.estado, Icons.map),
               const SizedBox(height: 4),
               _buildInfoRow('CEP', sector.cep, Icons.pin_drop),
            ],
          ),
        ),
      ),
    );

  Widget _buildInfoRow(String label, String value, IconData icon) => Row(
      children: [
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
}
