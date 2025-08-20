import 'package:gestaosh/core/models/cell_model.dart';
import 'package:gestaosh/features/cells/domain/repositories/cell_repository.dart';

class CellRepositoryMock implements CellRepository {
  final List<CellModel> _cells = <CellModel>[
    CellModel(
      id: '1',
      name: 'Célula Alpha',
      formador: 'João Silva',
      cev: 'CEV001',
      nivelFormativo: FormativeLevel.p1,
      horario: Schedule.segSex,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    CellModel(
      id: '2',
      name: 'Célula Beta',
      formador: 'Maria Santos',
      cev: 'CEV002',
      nivelFormativo: FormativeLevel.t2,
      horario: Schedule.sabado,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
    ),
    CellModel(
      id: '3',
      name: 'Célula Gamma',
      formador: 'Pedro Costa',
      cev: 'CEV003',
      nivelFormativo: FormativeLevel.definitivo,
      horario: Schedule.domingo,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<List<CellModel>> getAllCells() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return _cells.where((CellModel cell) => !cell.isDeleted).toList();
  }

  @override
  Future<CellModel> getCellById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final CellModel cell = _cells.firstWhere(
      (CellModel cell) => cell.id == id && !cell.isDeleted,
      orElse: () => throw Exception('Célula não encontrada'),
    );
    return cell;
  }

  @override
  Future<void> createCell(CellModel cell) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    _cells.add(cell);
  }

  @override
  Future<void> updateCell(CellModel updatedCell) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    final int index = _cells.indexWhere((CellModel cell) => cell.id == updatedCell.id);
    if (index != -1) {
      _cells[index] = updatedCell;
    } else {
      throw Exception('Célula não encontrada');
    }
  }

  @override
  Future<void> deleteCell(String id) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    final int index = _cells.indexWhere((CellModel cell) => cell.id == id);
    if (index != -1) {
      _cells[index] = _cells[index].copyWith(isDeleted: true);
    } else {
      throw Exception('Célula não encontrada');
    }
  }
}
