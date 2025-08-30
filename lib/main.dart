import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/routes/routes_generation_config.dart';
import 'package:finance_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       builder: (context, child) => MaterialApp.router(
//         routerConfig: RoutesGenerationConfig.goRouter,
//         debugShowCheckedModeBanner: false,
//         theme: AppTheme.lightTheme,
//       ),
//     );
//   }
// }
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final goRouter = GoRouter(
      routes: RoutesGenerationConfig.routes,
      initialLocation: AppRoutes.mainScreen, // or mainScreen
    );

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) => MaterialApp.router(
        routerConfig: goRouter,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
      ),
    );
  }
}
