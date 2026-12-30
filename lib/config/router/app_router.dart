import 'package:flowery/config/di/di.dart';
import 'package:flowery/config/router/app_routes.dart';
import 'package:flowery/config/services/token_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.signIn,
  debugLogDiagnostics: true,
  redirect: _authGuard,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const _ComingSoonScreen(title: 'Home'),
    ),

    GoRoute(
      path: AppRoutes.signIn,
      name: 'signIn',
      builder: (context, state) => const _ComingSoonScreen(title: 'Sign in'),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      name: 'signUp',
      builder: (context, state) => const _ComingSoonScreen(title: 'Sign up'),
    ),
    GoRoute(
      path: AppRoutes.forgetPassword,
      name: 'forgetPassword',
      builder: (context, state) =>
          const _ComingSoonScreen(title: 'Forget password'),
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
);

Future<String?> _authGuard(BuildContext context, GoRouterState state) async {
  final token = await getIt<TokenService>().getToken();
  final isSignedIn = token != null && token.isNotEmpty;
  final location = state.matchedLocation;
  final isAuthRoute =
      location == AppRoutes.signIn ||
      location == AppRoutes.signUp ||
      location == AppRoutes.forgetPassword;

  if (!isSignedIn && !isAuthRoute) return AppRoutes.signIn;
  if (isSignedIn && isAuthRoute) return AppRoutes.home;
  return null;
}

class _ComingSoonScreen extends StatelessWidget {
  const _ComingSoonScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title screen is not built yet')),
    );
  }
}
