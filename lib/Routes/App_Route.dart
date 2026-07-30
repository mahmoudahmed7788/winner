import 'package:go_router/go_router.dart';
import 'package:untitled2/Screens/Enter_Names_Page.dart';
import 'package:untitled2/Screens/Player_Count_Page.dart';
import 'package:untitled2/Screens/Score_Page.dart';
import 'package:untitled2/Screens/splash_screen.dart';

class AppRouter {
  final GoRouter appRoute = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/screentwo',
        builder: (context, state) => const PlayerCountPage(),
      ),

      GoRoute(
        path: '/screenthree',
        name: 'ScreenThree',
        builder: (context, state) {
          final count = state.extra as int;

          return EnterNamesPage(count: count);
        },
      ),

      GoRoute(
        path: '/screenFour',
        builder: (context, state){ final names = state.extra as List<String>;

    return ScorePage(names: names);
    },
      ),
    ],
  );
}