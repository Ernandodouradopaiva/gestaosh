import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/cell_model.dart';
import 'package:gestaosh/features/cells/domain/entities/cell_state.dart';
import 'package:gestaosh/features/cells/presentation/cubit/cell_cubit.dart';
import 'package:gestaosh/features/cells/presentation/widgets/custom_button.dart';
import 'package:gestaosh/features/cells/presentation/widgets/custom_text_field.dart';
import 'package:gestaosh/features/cells/presentation/widgets/custom_dropdown.dart';

class CellFormPage extends HookWidget {
  const CellFormPage({
    super.key,
    this.cell,
  });

  final CellModel? cell;

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = useTextEditingController(text: cell?.name ?? '');
    final TextEditingController formadorController = useTextEditingController(text: cell?.formador ?? '');
    final TextEditingController cevController = useTextEditingController(text: cell?.cev ?? '');
    final GlobalKey<FormState> formKey = useMemoized(GlobalKey<FormState>.new);
    
    final ValueNotifier<FormativeLevel> selectedNivelFormativo = useState<FormativeLevel>(
      cell?.nivelFormativo ?? FormativeLevel.p1,
    );
    final ValueNotifier<Schedule> selectedHorario = useState<Schedule>(
      cell?.horario ?? Schedule.segSex,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(cell == null ? 'Nova Célula' : 'Editar Célula'),
        leading: IconButton(
          onPressed: () => context.go('/cells'),
          icon: const Icon(Icons.arrow_back),
        ),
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
              context.go('/cells');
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
        builder: (BuildContext context, CellState state) {
          final bool isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  CustomTextField(
                    controller: nameController,
                    labelText: 'Nome da Célula',
                    hintText: 'Digite o nome da célula',
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, digite o nome da célula';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: formadorController,
                    labelText: 'Formador',
                    hintText: 'Digite o nome do formador',
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, digite o nome do formador';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: cevController,
                    labelText: 'CEV',
                    hintText: 'Digite o CEV',
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor, digite o CEV';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomDropdown<FormativeLevel>(
                    labelText: 'Nível Formativo',
                    value: selectedNivelFormativo.value,
                    items: FormativeLevel.values.map((FormativeLevel level) => DropdownMenuItem<FormativeLevel>(
                        value: level,
                        child: Text(_getFormativeLevelText(level)),
                      )).toList(),
                    onChanged: (FormativeLevel? value) => value != null ? selectedNivelFormativo.value = value : null,
                  ),
                  const SizedBox(height: 16),
                  CustomDropdown<Schedule>(
                    labelText: 'Horário',
                    value: selectedHorario.value,
                    items: Schedule.values.map((Schedule schedule) => DropdownMenuItem<Schedule>(
                        value: schedule,
                        child: Text(_getScheduleText(schedule)),
                      )).toList(),
                    onChanged: (Schedule? value) => value != null ? selectedHorario.value = value : null,
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            if (formKey.currentState!.validate()) {
                              final CellModel newCell = CellModel(
                                id: cell?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                                name: nameController.text.trim(),
                                formador: formadorController.text.trim(),
                                cev: cevController.text.trim(),
                                nivelFormativo: selectedNivelFormativo.value,
                                horario: selectedHorario.value,
                                createdAt: cell?.createdAt ?? DateTime.now(),
                                updatedAt: DateTime.now(),
                              );

                              if (cell == null) {
                                context.read<CellCubit>().createCell(newCell);
                              } else {
                                context.read<CellCubit>().updateCell(newCell);
                              }
                            }
                          },
                    child: Text(cell == null ? 'Criar Célula' : 'Atualizar Célula'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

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
