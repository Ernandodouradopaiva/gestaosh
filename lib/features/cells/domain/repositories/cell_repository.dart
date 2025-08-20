import 'package:gestaosh/core/models/cell_model.dart';

abstract class CellRepository {
  Future<List<CellModel>> getAllCells();
  Future<CellModel> getCellById(String id);
  Future<void> createCell(CellModel cell);
  Future<void> updateCell(CellModel cell);
  Future<void> deleteCell(String id);
}
