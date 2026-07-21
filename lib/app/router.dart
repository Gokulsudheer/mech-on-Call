import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';
import '../features/account/views/my_account_screen.dart';
import '../features/account/views/my_vehicles_page.dart';
import '../features/account/views/personal_information_screen.dart';
import '../features/auth/views/login_screen.dart';
import '../features/auth/views/otp_verification_screen.dart';
import '../features/auth/views/signup_screen.dart';
import '../features/home/views/bookings_screen.dart';
import '../features/home/views/history_screen.dart';
import '../features/home/views/home_screen.dart';
import '../features/home/views/profile_screen.dart';
import '../features/mechanic/views/booking_confirmation_screen.dart';
import '../features/mechanic/views/booking_details_screen.dart';
import '../features/mechanic/views/invoice_screen.dart';
import '../features/mechanic/views/mechanic_details_screen.dart';
import '../features/mechanic/views/track_placeholder_screen.dart';
import '../features/notifications/views/notifications_screen.dart';
import '../features/splash/views/splash_screen.dart';
import '../features/welcome/views/welcome_screen.dart';
import '../shared/models/booking_model.dart';
import '../shared/models/mechanic_model.dart';
import '../shared/widgets/placeholder_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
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
        builder: (context, state) => const OtpVerificationScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _ScaffoldWithNavBar(navigationShell: navigationShell);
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
          return _MechanicDetailsWrapper(mechanic: mechanic);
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

class _ScaffoldWithNavBar extends StatelessWidget {
  const _ScaffoldWithNavBar({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  int get _currentIndex => navigationShell.currentIndex;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onTap,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryContainer,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today_rounded),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _MechanicDetailsWrapper extends StatelessWidget {
  const _MechanicDetailsWrapper({required this.mechanic});

  final MechanicModel mechanic;

  @override
  Widget build(BuildContext context) {
    return MechanicDetailsScreen(mechanic: mechanic);
  }
}
