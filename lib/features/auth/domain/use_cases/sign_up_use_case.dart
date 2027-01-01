import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUseCase {
  AuthRepo _authRepo;
  SignUpUseCase(this._authRepo);

}