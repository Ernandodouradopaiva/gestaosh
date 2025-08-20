import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/core/models/sector_model.dart';
import 'package:gestaosh/core/utils/text_masks.dart';
import 'package:gestaosh/features/sectors/domain/entities/sector_state.dart';
import 'package:gestaosh/features/sectors/presentation/cubit/sector_cubit.dart';
import 'package:gestaosh/features/sectors/presentation/widgets/custom_button.dart';
import 'package:gestaosh/features/sectors/presentation/widgets/custom_text_field.dart';

class SectorFormPage extends HookWidget {
  const SectorFormPage({
    super.key,
    this.sector,
  });

  final SectorModel? sector;

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController(text: sector?.name ?? '');
    final logradouroController = useTextEditingController(text: sector?.logradouro ?? '');
    final numeroController = useTextEditingController(text: sector?.numero ?? '');
    final complementoController = useTextEditingController(text: sector?.complemento ?? '');
    final bairroController = useTextEditingController(text: sector?.bairro ?? '');
    final cidadeController = useTextEditingController(text: sector?.cidade ?? '');
    final estadoController = useTextEditingController(text: sector?.estado ?? '');
    final cepController = useTextEditingController(text: sector?.cep ?? '');
    final formKey = useMemoized(GlobalKey<FormState>.new);

    // Aplicar máscara de CEP
    useEffect(() {
      cepController.addListener(() {
        final text = cepController.text;
        final formatted = TextMasks.formatCep(text);
        if (text != formatted) {
          cepController.value = TextEditingValue(
            text: formatted,
            selection: TextSelection.collapsed(offset: formatted.length),
          );
        }
      });
      return cepController.dispose;
    }, [cepController]);

    return Scaffold(
      appBar: AppBar(
        title: Text(sector == null ? 'Novo Setor' : 'Editar Setor'),
        leading: IconButton(
          onPressed: () => context.go('/sectors'),
          icon: const Icon(Icons.arrow_back),
        ),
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
              context.go('/sectors');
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
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: nameController,
                      labelText: 'Nome do Setor',
                      hintText: 'Digite o nome do setor',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, digite o nome do setor';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: logradouroController,
                      labelText: 'Logradouro',
                      hintText: 'Digite o logradouro',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, digite o logradouro';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: CustomTextField(
                            controller: numeroController,
                            labelText: 'Número',
                            hintText: 'Nº',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor, digite o número';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 3,
                          child: CustomTextField(
                            controller: complementoController,
                            labelText: 'Complemento',
                            hintText: 'Apto, Sala, etc. (opcional)',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: bairroController,
                      labelText: 'Bairro',
                      hintText: 'Digite o bairro',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, digite o bairro';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: CustomTextField(
                            controller: cidadeController,
                            labelText: 'Cidade',
                            hintText: 'Digite a cidade',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor, digite a cidade';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 1,
                          child: CustomTextField(
                            controller: estadoController,
                            labelText: 'Estado',
                            hintText: 'UF',
                            textCapitalization: TextCapitalization.characters,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor, digite o estado';
                              }
                              if (value.length != 2) {
                                return 'Digite apenas a sigla (2 letras)';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: cepController,
                      labelText: 'CEP',
                      hintText: '00.000-000',
                      keyboardType: TextInputType.number,
                      inputFormatters: [TextMasks.cepMask],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor, digite o CEP';
                        }
                        if (!TextMasks.isValidCep(value)) {
                          return 'Por favor, digite um CEP válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    CustomButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                final newSector = SectorModel(
                                  id: sector?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                                  name: nameController.text.trim(),
                                  logradouro: logradouroController.text.trim(),
                                  numero: numeroController.text.trim(),
                                  complemento: complementoController.text.trim().isEmpty 
                                      ? null 
                                      : complementoController.text.trim(),
                                  bairro: bairroController.text.trim(),
                                  cidade: cidadeController.text.trim(),
                                  estado: estadoController.text.trim().toUpperCase(),
                                  cep: cepController.text.trim(),
                                  createdAt: sector?.createdAt ?? DateTime.now(),
                                  updatedAt: DateTime.now(),
                                );

                                if (sector == null) {
                                  context.read<SectorCubit>().createSector(newSector);
                                } else {
                                  context.read<SectorCubit>().updateSector(newSector);
                                }
                              }
                            },
                      child: Text(sector == null ? 'Criar Setor' : 'Atualizar Setor'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
