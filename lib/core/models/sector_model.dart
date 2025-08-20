import 'package:freezed_annotation/freezed_annotation.dart';

part 'sector_model.freezed.dart';
part 'sector_model.g.dart';

@freezed
class SectorModel with _$SectorModel {
  const factory SectorModel({
    required String id,
    required String name,
    required String logradouro,
    required String numero,
    required String bairro,
    required String cidade,
    required String estado,
    required String cep,
    String? complemento,
    @JsonKey(includeFromJson: true, includeToJson: false)
    required DateTime createdAt,
    @JsonKey(includeFromJson: true, includeToJson: false)
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
  }) = _SectorModel;

  factory SectorModel.fromJson(Map<String, dynamic> json) =>
      _$SectorModelFromJson(json);
}
