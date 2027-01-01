import 'package:flowery/config/base_state/base_state.dart';
import 'package:flowery/features/auth/domain/entities/auth_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with $_AuthState {
  const factory AuthState({
    @Default(BaseState<AuthEntity>())
    BaseState<AuthEntity> authState,

}) = _AuthState;
}