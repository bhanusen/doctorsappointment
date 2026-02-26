import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/signup_screen.dart';
import '../../features/dashboard_screen.dart';
import '../../features/auth/auth_notifier.dart';
import '../../features/patient/doctor_model.dart';
import '../../features/patient/doctor_detail_screen.dart';
import '../../features/patient/medical_records_screen.dart';
import '../../features/patient/document_upload_screen.dart';
import '../../features/doctor/availability_settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      final authState = ref.watch(authStateProvider);
      final isLoggingIn = state.uri.path == '/login' || state.uri.path == '/signup' || state.uri.path == '/onboarding';

      if (authState.status == AuthStatus.unauthenticated) {
        return isLoggingIn ? null : '/login';
      }

      if (authState.status == AuthStatus.authenticated) {
        return isLoggingIn ? '/dashboard' : null;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/doctor-detail',
        builder: (context, state) {
          final doctor = state.extra as DoctorModel;
          return DoctorDetailScreen(doctor: doctor);
        },
      ),
      GoRoute(
        path: '/medical-records',
        builder: (context, state) => const MedicalRecordsScreen(),
      ),
      GoRoute(
        path: '/upload-record',
        builder: (context, state) => const DocumentUploadScreen(),
      ),
      GoRoute(
        path: '/availability-settings',
        builder: (context, state) => const AvailabilitySettingsScreen(),
      ),
    ],
  );
});
