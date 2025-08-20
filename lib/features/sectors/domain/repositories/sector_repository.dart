import 'package:gestaosh/core/models/sector_model.dart';

abstract class SectorRepository {
  Future<List<SectorModel>> getAllSectors();
  Future<SectorModel> getSectorById(String id);
  Future<void> createSector(SectorModel sector);
  Future<void> updateSector(SectorModel sector);
  Future<void> deleteSector(String id);
}
