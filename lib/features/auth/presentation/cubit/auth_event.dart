import 'package:flowery/features/auth/domain/request_params/sign_up_request.dart';

sealed class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final SignUpRequest userData;
  SignUpEvent(this.userData);
}

class LoginEvent extends AuthEvent{
}
class ForgetPasswordEvent extends AuthEvent {}

class VerifyResetCodeEvent extends AuthEvent{}

