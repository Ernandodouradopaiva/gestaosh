import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gestaosh/core/models/sector_model.dart';
import 'package:gestaosh/features/sectors/domain/entities/sector_state.dart';
import 'package:gestaosh/features/sectors/domain/repositories/sector_repository.dart';

class SectorCubit extends Cubit<SectorState> {
  SectorCubit(this._sectorRepository) : super(const SectorState.initial());

  final SectorRepository _sectorRepository;

  Future<void> loadSectors() async {
    try {
      emit(const SectorState.loading());
      final sectors = await _sectorRepository.getAllSectors();
      emit(SectorState.loaded(sectors));
    } catch (e) {
      emit(SectorState.error(e.toString()));
    }
  }

  Future<void> createSector(SectorModel sector) async {
    try {
      emit(const SectorState.loading());
      await _sectorRepository.createSector(sector);
      await loadSectors();
      emit(const SectorState.success('Setor criado com sucesso!'));
    } catch (e) {
      emit(SectorState.error(e.toString()));
    }
  }

  Future<void> updateSector(SectorModel sector) async {
    try {
      emit(const SectorState.loading());
      await _sectorRepository.updateSector(sector);
      await loadSectors();
      emit(const SectorState.success('Setor atualizado com sucesso!'));
    } catch (e) {
      emit(SectorState.error(e.toString()));
    }
  }

  Future<void> deleteSector(String id) async {
    try {
      emit(const SectorState.loading());
      await _sectorRepository.deleteSector(id);
      await loadSectors();
      emit(const SectorState.success('Setor excluído com sucesso!'));
    } catch (e) {
      emit(SectorState.error(e.toString()));
    }
  }
}
