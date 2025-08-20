import 'package:gestaosh/core/models/sector_model.dart';
import 'package:gestaosh/features/sectors/domain/repositories/sector_repository.dart';

class SectorRepositoryMock implements SectorRepository {
  final List<SectorModel> _sectors = [
    SectorModel(
      id: '1',
      name: 'Setor Central',
      logradouro: 'Rua das Flores',
      numero: '123',
      complemento: 'Sala 101',
      bairro: 'Centro',
      cidade: 'São Paulo',
      estado: 'SP',
      cep: '12.345-678',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now(),
    ),
    SectorModel(
      id: '2',
      name: 'Setor Norte',
      logradouro: 'Avenida Principal',
      numero: '456',
      complemento: null,
      bairro: 'Jardim das Palmeiras',
      cidade: 'Rio de Janeiro',
      estado: 'RJ',
      cep: '98.765-432',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      updatedAt: DateTime.now(),
    ),
    SectorModel(
      id: '3',
      name: 'Setor Sul',
      logradouro: 'Rua do Comércio',
      numero: '789',
      complemento: 'Loja 5',
      bairro: 'Vila Nova',
      cidade: 'Belo Horizonte',
      estado: 'MG',
      cep: '45.678-901',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Future<List<SectorModel>> getAllSectors() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _sectors.where((sector) => !sector.isDeleted).toList();
  }

  @override
  Future<SectorModel> getSectorById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final sector = _sectors.firstWhere(
      (sector) => sector.id == id && !sector.isDeleted,
      orElse: () => throw Exception('Setor não encontrado'),
    );
    return sector;
  }

  @override
  Future<void> createSector(SectorModel sector) async {
    await Future.delayed(const Duration(seconds: 1));
    _sectors.add(sector);
  }

  @override
  Future<void> updateSector(SectorModel updatedSector) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _sectors.indexWhere((sector) => sector.id == updatedSector.id);
    if (index != -1) {
      _sectors[index] = updatedSector;
    } else {
      throw Exception('Setor não encontrado');
    }
  }

  @override
  Future<void> deleteSector(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _sectors.indexWhere((sector) => sector.id == id);
    if (index != -1) {
      _sectors[index] = _sectors[index].copyWith(isDeleted: true);
    } else {
      throw Exception('Setor não encontrado');
    }
  }
}
