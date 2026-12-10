import 'dart:async';

import '../screens/top.dart';
import '../screens/login.dart';
import '../screens/my_page.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Stream<User?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<User?> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

const _publicPaths = {'/', '/top', '/login'};

final routerProvider = Provider<GoRouter>((ref) {
  final auth = FirebaseAuth.instance;
  final refresh = _AuthRefresh(auth.authStateChanges());
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final loggedIn = auth.currentUser != null;
      final path = state.matchedLocation;

      if (!loggedIn && !_publicPaths.contains(path)) return '/login';
      if (loggedIn && path == '/login') return '/my_page';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const Top()),
      GoRoute(path: '/top', builder: (_, _) => const Top()),
      GoRoute(path: '/login', builder: (_, _) => const Login()),
      GoRoute(path: '/my_page', builder: (_, _) => const MyPage()),
    ],
  );
});
