import 'package:flowery/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordUseCase {
  AuthRepo _authRepo;
  ForgetPasswordUseCase(this._authRepo);
}