import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_state.freezed.dart';

@freezed
abstract class BaseState<T> with _$BaseState<T> {
  const factory BaseState({
    @Default(false) bool isLoading,
    String? errorMessage,
    T? data,
    bool? clearError,
  }) = _BaseState<T>;
}
