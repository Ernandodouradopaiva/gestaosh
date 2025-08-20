import 'package:freezed_annotation/freezed_annotation.dart';

part 'cell_model.freezed.dart';
part 'cell_model.g.dart';

enum FormativeLevel {
  @JsonValue('P1')
  p1,
  @JsonValue('P2')
  p2,
  @JsonValue('D1')
  d1,
  @JsonValue('D2')
  d2,
  @JsonValue('T1')
  t1,
  @JsonValue('T2')
  t2,
  @JsonValue('T3')
  t3,
  @JsonValue('T4')
  t4,
  @JsonValue('T5')
  t5,
  @JsonValue('PERMANENTE')
  permanente,
  @JsonValue('DEFINITIVO')
  definitivo,
}

enum Schedule {
  @JsonValue('Seg e Sex')
  segSex,
  @JsonValue('Sábado')
  sabado,
  @JsonValue('Domingo')
  domingo,
}

@freezed
class CellModel with _$CellModel {
  const factory CellModel({
    required String id,
    required String name,
    required String formador,
    required String cev,
    required FormativeLevel nivelFormativo,
    required Schedule horario,
    @JsonKey(includeFromJson: true, includeToJson: false)
    required DateTime createdAt,
    @JsonKey(includeFromJson: true, includeToJson: false)
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
  }) = _CellModel;

  factory CellModel.fromJson(Map<String, dynamic> json) =>
      _$CellModelFromJson(json);
}
