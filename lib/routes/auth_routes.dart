import 'package:go_router/go_router.dart';
import '../auth/login_screen.dart';
import '../auth/register_screen.dart';
import 'routes_name.dart';

final authRouts = [
  GoRoute(
    path: Routes.login,
    builder: (context, state) => const LoginScreen()
  ),
  GoRoute(
    path: Routes.register,
    builder: (context, state) => const RegisterScreen()
  ),
];