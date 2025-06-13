// import 'package:amoon_clinic_and_tc/core/router/app_router.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'core/config/supabase_config.dart';
// // import 'core/router/app_router.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await EasyLocalization.ensureInitialized();
//   await initSupabase();

//   runApp(
//     ProviderScope(
//       child: EasyLocalization(
//         supportedLocales: [Locale('en'), Locale('ar')],
//         path: 'assets/translation',
//         fallbackLocale: Locale('ar'),
//         child: MyApp(),
//       ),
//     ),
//   );
// }

// class MyApp extends ConsumerWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context,WidgetRef ref) {
//   // final goRouter = ref.read(routerProvider);
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       minTextAdapt: true,
//       builder: (_, __) => MaterialApp.router(
//         title: 'Amoon Clinic & TC',
//         routerConfig: goRouter,
//         localizationsDelegates: context.localizationDelegates,
//         supportedLocales: context.supportedLocales,
//         locale: context.locale,
//         builder: EasyLoading.init(),
//       ),
//     );
//   }
// }
import 'package:amoon_clinic_and_tc/shared/theme/theme.dart';
import 'package:flutter/material.dart';
import 'core/router/app_router.dart';

void main() {
  runApp(const AmoonApp());
}

class AmoonApp extends StatelessWidget {
  const AmoonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Amoon Clinic & Training Center',
      theme: ThemeData(
        primaryColor: AmoonColors.primary,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
