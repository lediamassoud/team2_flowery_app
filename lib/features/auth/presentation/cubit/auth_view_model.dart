import 'package:flowery/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthViewModel extends Cubit<AuthState>{
  AuthViewModel():super(AuthState());
}