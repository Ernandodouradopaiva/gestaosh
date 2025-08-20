import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gestaosh/core/models/cell_model.dart';

part 'cell_state.freezed.dart';

@freezed
class CellState with _$CellState {
  const factory CellState.initial() = _Initial;
  const factory CellState.loading() = _Loading;
  const factory CellState.loaded(List<CellModel> cells) = _Loaded;
  const factory CellState.error(String message) = _Error;
  const factory CellState.success(String message) = _Success;
}

@freezed
class CellFormState with _$CellFormState {
  const factory CellFormState.initial() = _FormInitial;
  const factory CellFormState.loading() = _FormLoading;
  const factory CellFormState.success(String message) = _FormSuccess;
  const factory CellFormState.error(String message) = _FormError;
}
