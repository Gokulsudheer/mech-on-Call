import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../Application/providers/auth_provider.dart';
import '../../UI/screens/account/my_account_screen.dart';
import '../../UI/screens/account/my_vehicles_page.dart';
import '../../UI/screens/account/personal_information_screen.dart';
import '../../UI/screens/auth/login_screen.dart';
import '../../UI/screens/auth/otp_verification_screen.dart';
import '../../UI/screens/auth/signup_screen.dart';
import '../../UI/screens/home/bookings_screen.dart';
import '../../UI/screens/home/history_screen.dart';
import '../../UI/screens/home/home_screen.dart';
import '../../UI/screens/home/profile_screen.dart';
import '../../UI/screens/mechanic/booking_confirmation_screen.dart';
import '../../UI/screens/mechanic/booking_details_screen.dart';
import '../../UI/screens/mechanic/invoice_screen.dart';
import '../../UI/screens/mechanic/mechanic_details_screen.dart';
import '../../UI/screens/mechanic/track_placeholder_screen.dart';
import '../../UI/screens/notifications/notifications_screen.dart';
import '../../UI/screens/splash/splash_screen.dart';
import '../../UI/screens/welcome/welcome_screen.dart';
import '../../Infra/api/models/booking_model.dart';
import '../../Infra/api/models/mechanic_model.dart';
import '../../UI/widgets/placeholder_page.dart';
import '../../UI/navigation/scaffold_with_nav_bar.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup' ||
          state.matchedLocation == '/welcome' ||
          state.matchedLocation == '/';
      final isOtpRoute = state.matchedLocation == '/otp';

      if (!isLoggedIn && !isAuthRoute && !isOtpRoute) {
        return '/welcome';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (context, state) {
          final phoneNumber = state.extra as String?;
          return OtpVerificationScreen(phoneNumber: phoneNumber);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/bookings',
                name: 'bookings',
                builder: (context, state) => const BookingsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                name: 'history',
                builder: (context, state) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/mechanic-details',
        name: 'mechanic-details',
        builder: (context, state) {
          final mechanic = state.extra as MechanicModel;
          return MechanicDetailsScreen(mechanic: mechanic);
        },
      ),
      GoRoute(
        path: '/booking-confirmation',
        name: 'booking-confirmation',
        builder: (context, state) => const BookingConfirmationScreen(),
      ),
      GoRoute(
        path: '/track-mechanic',
        name: 'track-mechanic',
        builder: (context, state) => const TrackPlaceholderScreen(),
      ),
      GoRoute(
        path: '/booking-details',
        name: 'booking-details',
        builder: (context, state) {
          final booking = state.extra as BookingModel;
          return BookingDetailsScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/invoice',
        name: 'invoice',
        builder: (context, state) {
          final booking = state.extra as BookingModel;
          return InvoiceScreen(booking: booking);
        },
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/my-account',
        name: 'my-account',
        builder: (context, state) => const MyAccountScreen(),
      ),
      GoRoute(
        path: '/personal-information',
        name: 'personal-information',
        builder: (context, state) => const PersonalInformationScreen(),
      ),
      GoRoute(
        path: '/my-vehicles',
        name: 'my-vehicles',
        builder: (context, state) => const MyVehiclesPage(),
      ),
      GoRoute(
        path: '/saved-addresses',
        name: 'saved-addresses',
        builder: (context, state) => const PlaceholderPage(
          title: 'Saved Addresses',
          icon: Icons.location_on_outlined,
        ),
      ),
      GoRoute(
        path: '/payment-methods',
        name: 'payment-methods',
        builder: (context, state) => const PlaceholderPage(
          title: 'Payment Methods',
          icon: Icons.payment_rounded,
        ),
      ),
      GoRoute(
        path: '/privacy-security',
        name: 'privacy-security',
        builder: (context, state) => const PlaceholderPage(
          title: 'Privacy & Security',
          icon: Icons.security_rounded,
        ),
      ),
      GoRoute(
        path: '/help-support',
        name: 'help-support',
        builder: (context, state) => const PlaceholderPage(
          title: 'Help & Support',
          icon: Icons.help_outline_rounded,
        ),
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        builder: (context, state) => const PlaceholderPage(
          title: 'About Mechoncall',
          icon: Icons.info_outline_rounded,
        ),
      ),
      GoRoute(
        path: '/app-settings',
        name: 'app-settings',
        builder: (context, state) => const PlaceholderPage(
          title: 'App Settings',
          icon: Icons.settings_outlined,
        ),
      ),
    ],
  );
});
