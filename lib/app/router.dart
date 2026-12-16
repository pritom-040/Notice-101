import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'notices',
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
    redirect: (context, state) {
      if (state.matchedLocation != '/') {
        return '/';
      }
      return null;
    },
  );
}
