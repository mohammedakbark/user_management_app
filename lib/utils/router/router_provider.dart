import 'package:go_router/go_router.dart';
import 'package:zilmoney/screens/user_list_screen.dart';
import 'package:zilmoney/utils/router/router_path.dart';

GoRoute router = GoRoute(
  path: initial,
  routes: [
    GoRoute(path: initial, builder: (context, state) => UserListScreen()),
  ],
);
