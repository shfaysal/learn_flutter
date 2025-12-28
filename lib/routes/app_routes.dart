import 'package:e_shop/routes/routes_name.dart';
import 'package:go_router/go_router.dart';
import 'auth_routes.dart';
import 'app_routes_config.dart';

final router = GoRouter(
  initialLocation: Routes.login,
  routes: [
    ...authRouts,
    ...appRoutes,
  ],
);