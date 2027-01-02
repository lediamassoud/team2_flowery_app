import 'package:flowery/config/base_response/base_response.dart';
import 'package:flowery/features/auth/domain/entities/auth_entity.dart';
import 'package:flowery/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:flowery/features/auth/presentation/cubit/auth_event.dart';
import 'package:flowery/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthViewModel extends Cubit<AuthState>{
  final SignUpUseCase _signUpUseCase;


  // ================= EVENTS =================

  void doEvent(AuthEvent authEvent) {
    switch (authEvent) {
      case SignUpEvent():
        _signUp(authEvent);
      case LoginEvent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case ForgetPasswordEvent():
        // TODO: Handle this case.
        throw UnimplementedError();
      case VerifyResetCodeEvent():
        // TODO: Handle this case.
        throw UnimplementedError();
}  }

  // ================= SIGN UP =================

  Future<void> _signUp(SignUpEvent event) async {
    emit(
      state.copyWith(
        authState: state.authState.copyWith(
          isLoading: true,

        ),
      ),
    );

    final result = await _signUpUseCase.signUpCall(
      event.userData,
    );

    switch (result) {
      case SuccessBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              data: result.data,
              clearError: true,
            ),
          ),
        );

      case ErrorBaseResponse<AuthEntity>():
        emit(
          state.copyWith(
            authState: state.authState.copyWith(
              isLoading: false,
              errorMessage: result.errMessage,
            ),
          ),
        );
    }
  }

  AuthViewModel(this._signUpUseCase):super(AuthState());
}