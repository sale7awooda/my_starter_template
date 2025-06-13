// import 'package:go_router/go_router.dart';
// import '../../features/splash/splash_screen.dart';
// import '../../features/auth/login_screen.dart';
// import '../../features/auth/signup_screen.dart';
// import '../../features/auth/forgot_password_screen.dart';

// final goRouter = GoRouter(
//   routes: [
//     GoRoute(path: '/', builder: (context, state) => SplashScreen()),
//     GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
//     GoRoute(path: '/signup', builder: (context, state) => SignUpScreen()),
//     GoRoute(path: '/forgot-password', builder: (context, state) => ForgotPasswordScreen()),
//   ],
// );
import 'package:amoon_clinic_and_tc/features/public/about/about_page.dart';
import 'package:amoon_clinic_and_tc/features/public/appointments/appointments_page.dart';
import 'package:amoon_clinic_and_tc/features/public/appointments/booking_page.dart';
import 'package:amoon_clinic_and_tc/features/public/appointments/dummy_doctor.dart';
import 'package:amoon_clinic_and_tc/features/public/contact/contact_page.dart';
import 'package:amoon_clinic_and_tc/features/public/courses/courses_page.dart';
import 'package:amoon_clinic_and_tc/features/public/home/home_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, __) => const HomePage()),
      GoRoute(
          path: '/appointments', builder: (_, __) => const AppointmentsPage()),
      GoRoute(path: '/courses', builder: (_, __) => const CoursesPage()),
      GoRoute(path: '/about', builder: (_, __) => const AboutPage()),
      GoRoute(path: '/contact', builder: (_, __) => const ContactPage()),
      GoRoute(
        path: '/appointments/book',
        builder: (context, state) {
          final doctor = state.extra as Doctor;
          return BookAppointmentPage(doctor: doctor);
        },
      ),
    ],
  );
}
