import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/entities/user_entity.dart';
import '../providers/session_provider.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/categories/presentation/create_offer_screen.dart';
import '../../features/categories/presentation/onboarding_screen.dart';
import '../../features/chat/presentation/chat_screen.dart';
import '../../features/match/presentation/match_screen.dart';
import '../../features/profile/presentation/profile_setup_screen.dart';
import '../../features/swipe/presentation/home_screen.dart';

class AppPaths {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const profileSetup = '/profile-setup';
  static const createOffer = '/create-offer';
  static const home = '/home';
  static const match = '/match';
  static const chat = '/chat';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.onDispose(refresh.dispose);
  ref.listen<SessionState>(sessionProvider, (_, __) => refresh.value++);

  return GoRouter(
    initialLocation: AppPaths.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final s = ref.read(sessionProvider);

      if (loc == AppPaths.splash || loc == AppPaths.match || loc == AppPaths.chat) {
        return null;
      }

      if (!s.onboardingCompleted) {
        return loc == AppPaths.onboarding ? null : AppPaths.onboarding;
      }
      if (!s.profileCompleted) {
        return loc == AppPaths.profileSetup ? null : AppPaths.profileSetup;
      }
      if (!s.offerCompleted) {
        return loc == AppPaths.createOffer ? null : AppPaths.createOffer;
      }

      if (s.isReadyToSwipe) {
        final stuckOnGate = loc == AppPaths.onboarding ||
            loc == AppPaths.profileSetup ||
            loc == AppPaths.createOffer;
        if (stuckOnGate) return AppPaths.home;
      }

      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: AppPaths.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppPaths.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppPaths.profileSetup,
        name: 'profile_setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: AppPaths.createOffer,
        name: 'create_offer',
        builder: (context, state) => const CreateOfferScreen(),
      ),
      GoRoute(
        path: AppPaths.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppPaths.match,
        name: 'match',
        builder: (context, state) {
          final user = state.extra is UserEntity ? state.extra as UserEntity : null;
          return MatchScreen(matchedUser: user);
        },
      ),
      GoRoute(
        path: AppPaths.chat,
        name: 'chat',
        builder: (context, state) {
          final user = state.extra is UserEntity ? state.extra as UserEntity : null;
          return ChatScreen(peer: user);
        },
      ),
    ],
  );
});
