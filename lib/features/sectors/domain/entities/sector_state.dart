import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gestaosh/core/models/sector_model.dart';

part 'sector_state.freezed.dart';

@freezed
class SectorState with _$SectorState {
  const factory SectorState.initial() = _Initial;
  const factory SectorState.loading() = _Loading;
  const factory SectorState.loaded(List<SectorModel> sectors) = _Loaded;
  const factory SectorState.error(String message) = _Error;
  const factory SectorState.success(String message) = _Success;
}

@freezed
class SectorFormState with _$SectorFormState {
  const factory SectorFormState.initial() = _FormInitial;
  const factory SectorFormState.loading() = _FormLoading;
  const factory SectorFormState.success(String message) = _FormSuccess;
  const factory SectorFormState.error(String message) = _FormError;
}
