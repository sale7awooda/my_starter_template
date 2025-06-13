
// import 'package:amoon_clinic_and_tc/features/auth/auth_provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// final routerProvider = Provider<GoRouter>((ref) {
//   final authState = ref.watch(authStateProvider);

//   return GoRouter(
//     initialLocation: '/',
//     redirect: (context, state) {
//       final loggedIn = authState.asData?.value?.user != null;
//       final loggingInOrWebsite = state.path == '/login' || state.path!.startsWith('/web/');
//       if (!loggedIn && !loggingInOrWebsite) return '/login';
//       if (loggedIn && state.path == '/login') return '/admin';
//       return null;
//     },
//     routes: [
//       // GoRoute(path: '/login', builder: (_, __) => LoginPage()),
//       // GoRoute(path: '/web/home', builder: (_, __) => HomePage()),
//       // GoRoute(path: '/web/about', builder: (_, __) => AboutPage()),
//       // GoRoute(path: '/web/contact', builder: (_, __) => ContactPage()),
//       // GoRoute(path: '/admin', builder: (_, __) => DashboardPage(), routes: [
//       //   GoRoute(path: 'doctors', builder: (_, __) => DoctorsPage()),
//       //   GoRoute(path: 'courses', builder: (_, __) => CoursesPage()),
//       //   GoRoute(path: 'users', builder: (_, __) => UsersPage()),
//       //   GoRoute(path: 'appointments', builder: (_, __) => AppointmentsPage()),
//       // ]),
//     ],
//   );
// });
