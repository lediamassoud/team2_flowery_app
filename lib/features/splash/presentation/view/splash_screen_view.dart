import 'package:flowery/config/di/di.dart';
import 'package:flowery/config/router/app_routes.dart';
import 'package:flowery/config/services/token_service.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextScreen();
  }

  Future<void> _decideNextScreen() async {
    final token = await getIt<TokenService>().getToken();
    if (!mounted) return;
    final hasToken = token != null && token.isNotEmpty;
    context.go(hasToken ? AppRoutes.home : AppRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
