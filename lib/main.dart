import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'config/app_routes.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/main/main_shell.dart';
import 'screens/attractions/attractions_screen.dart';
import 'screens/attractions/attraction_detail_screen.dart';
import 'screens/booking/booking_flow_screen.dart';
import 'screens/booking/booking_success_screen.dart';
import 'screens/tickets/tickets_screen.dart';
import 'screens/tickets/qr_detail_screen.dart';
import 'screens/passes/passes_screen.dart';
import 'screens/events/events_screen.dart';
import 'screens/events/event_detail_screen.dart';
import 'screens/favorites/favorites_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/support/support_screen.dart';
import 'screens/feedback/feedback_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/verifier/verifier_login_screen.dart';
import 'screens/verifier/verifier_dashboard_screen.dart';
import 'screens/verifier/qr_scanner_screen.dart';
import 'screens/verifier/verification_result_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VistaApp());
}

class VistaApp extends StatelessWidget {
  const VistaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VISTA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light, // Change to ThemeMode.system if supporting dynamic system theme
      home: const LoginScreen(),
      routes: {
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.otp: (context) => const OtpScreen(),
        AppRoutes.main: (context) => const MainShell(),
        AppRoutes.attractions: (context) => const AttractionsScreen(),
        AppRoutes.attractionDetail: (context) => const AttractionDetailScreen(),
        AppRoutes.bookingFlow: (context) => const BookingFlowScreen(),
        AppRoutes.bookingSuccess: (context) => const BookingSuccessScreen(),
        AppRoutes.tickets: (context) => const TicketsScreen(),
        AppRoutes.qrDetail: (context) => const QrDetailScreen(),
        AppRoutes.passes: (context) => const PassesScreen(),
        AppRoutes.events: (context) => const EventsScreen(),
        AppRoutes.eventDetail: (context) => const EventDetailScreen(),
        AppRoutes.favorites: (context) => const FavoritesScreen(),
        AppRoutes.notifications: (context) => const NotificationsScreen(),
        AppRoutes.support: (context) => const SupportScreen(),
        AppRoutes.feedback: (context) => const FeedbackScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
        AppRoutes.verifierLogin: (context) => const VerifierLoginScreen(),
        AppRoutes.verifierDashboard: (context) => const VerifierDashboardScreen(),
        AppRoutes.qrScanner: (context) => const QrScannerScreen(),
        AppRoutes.verificationResult: (context) => const VerificationResultScreen(),
      },
    );
  }
}
