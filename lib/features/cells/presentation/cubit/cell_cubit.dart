import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestaosh/core/models/cell_model.dart';
import 'package:gestaosh/features/cells/domain/entities/cell_state.dart';
import 'package:gestaosh/features/cells/domain/repositories/cell_repository.dart';

class CellCubit extends Cubit<CellState> {
  CellCubit(this._cellRepository) : super(const CellState.initial());

  final CellRepository _cellRepository;

  Future<void> loadCells() async {
    try {
      emit(const CellState.loading());
      final List<CellModel> cells = await _cellRepository.getAllCells();
      emit(CellState.loaded(cells));
    } catch (e) {
      emit(CellState.error(e.toString()));
    }
  }

  Future<void> createCell(CellModel cell) async {
    try {
      emit(const CellState.loading());
      await _cellRepository.createCell(cell);
      await loadCells();
      emit(const CellState.success('Célula criada com sucesso!'));
    } catch (e) {
      emit(CellState.error(e.toString()));
    }
  }

  Future<void> updateCell(CellModel cell) async {
    try {
      emit(const CellState.loading());
      await _cellRepository.updateCell(cell);
      await loadCells();
      emit(const CellState.success('Célula atualizada com sucesso!'));
    } catch (e) {
      emit(CellState.error(e.toString()));
    }
  }

  Future<void> deleteCell(String id) async {
    try {
      emit(const CellState.loading());
      await _cellRepository.deleteCell(id);
      await loadCells();
      emit(const CellState.success('Célula excluída com sucesso!'));
    } catch (e) {
      emit(CellState.error(e.toString()));
    }
  }
}
