sealed class AuthEvent {}

class SignUpEvent extends AuthEvent {

}

class LoginEvent extends AuthEvent{
}
class ForgetPasswordEvent extends AuthEvent {}

class VerifyResetCodeEvent extends AuthEvent{}

