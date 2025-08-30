// import 'package:finance_app/core/routes/app_routes.dart';
// import 'package:finance_app/features/auth/view/forget_password.dart';
// import 'package:finance_app/features/auth/view/login_screen.dart';
// import 'package:finance_app/features/auth/view/new_password.dart';
// import 'package:finance_app/features/auth/view/otp_verification.dart';
// import 'package:finance_app/features/auth/view/password_changed.dart';
// import 'package:finance_app/features/auth/view/register_screen.dart';
// import 'package:finance_app/features/home/view/home_screen.dart';
// import 'package:finance_app/features/main_screen/view/main_screen.dart';
// import 'package:finance_app/features/on_boarding/view/on_boarding_screen.dart';
// import 'package:go_router/go_router.dart';

// class RoutesGenerationConfig {
//   static GoRouter goRouter = GoRouter(
//     routes: [
//       GoRoute(
//         path: AppRoutes.onBoardingScreen,
//         builder: (_, __) => const OnBoardingScreen(),
//         name: AppRoutes.onBoardingScreen,
//       ),
//       GoRoute(
//         path: AppRoutes.loginScreen,
//         builder: (_, __) => const LoginScreen(),
//         name: AppRoutes.loginScreen,
//       ),
//       GoRoute(
//         path: AppRoutes.registerScreen,
//         builder: (_, __) => const RegisterScreen(),
//         name: AppRoutes.registerScreen,
//       ),
//       GoRoute(
//         path: AppRoutes.forgetPassword,
//         builder: (_, __) => const ForgetPasswordScreen(),
//         name: AppRoutes.forgetPassword,
//       ),
//       GoRoute(
//         path: AppRoutes.newPassword,
//         builder: (_, __) => const NewPassword(),
//         name: AppRoutes.newPassword,
//       ),
//       GoRoute(
//         path: AppRoutes.passwordChanged,
//         builder: (_, __) => const PasswordChanged(),
//         name: AppRoutes.passwordChanged,
//       ),
//       GoRoute(
//         path: AppRoutes.otpVerification,
//         builder: (_, __) => const OtpVerification(),
//         name: AppRoutes.otpVerification,
//       ),
//       GoRoute(
//         path: AppRoutes.mainScreen,
//         builder: (_, __) => const MainScreen(),
//         name: AppRoutes.mainScreen,
//       ),
//       GoRoute(
//         path: AppRoutes.homeScreen,
//         builder: (_, __) => const HomeScreen(),
//         name: AppRoutes.homeScreen,
//       ),
//     ],
//     initialLocation: AppRoutes.mainScreen,
//   );
// }

import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import 'package:finance_app/features/auth/view/forget_password.dart';
import 'package:finance_app/features/auth/view/login_screen.dart';
import 'package:finance_app/features/auth/view/new_password.dart';
import 'package:finance_app/features/auth/view/otp_verification.dart';
import 'package:finance_app/features/auth/view/password_changed.dart';
import 'package:finance_app/features/auth/view/register_screen.dart';
import 'package:finance_app/features/home/view/home_screen.dart';
import 'package:finance_app/features/main_screen/view/main_screen.dart';
import 'package:finance_app/features/on_boarding/view/on_boarding_screen.dart';

class RoutesGenerationConfig {
  static List<GoRoute> routes = [
    GoRoute(
      path: AppRoutes.onBoardingScreen,
      builder: (_, __) => const OnBoardingScreen(),
      name: AppRoutes.onBoardingScreen,
    ),
    GoRoute(
      path: AppRoutes.loginScreen,
      builder: (_, __) => const LoginScreen(),
      name: AppRoutes.loginScreen,
    ),
    GoRoute(
      path: AppRoutes.registerScreen,
      builder: (_, __) => const RegisterScreen(),
      name: AppRoutes.registerScreen,
    ),
    GoRoute(
      path: AppRoutes.forgetPassword,
      builder: (_, __) => const ForgetPasswordScreen(),
      name: AppRoutes.forgetPassword,
    ),
    GoRoute(
      path: AppRoutes.newPassword,
      builder: (_, __) => const NewPassword(),
      name: AppRoutes.newPassword,
    ),
    GoRoute(
      path: AppRoutes.passwordChanged,
      builder: (_, __) => const PasswordChanged(),
      name: AppRoutes.passwordChanged,
    ),
    GoRoute(
      path: AppRoutes.otpVerification,
      builder: (_, __) => const OtpVerification(),
      name: AppRoutes.otpVerification,
    ),
    GoRoute(
      path: AppRoutes.mainScreen,
      builder: (_, __) => const MainScreen(),
      name: AppRoutes.mainScreen,
    ),
    GoRoute(
      path: AppRoutes.homeScreen,
      builder: (_, __) => const HomeScreen(),
      name: AppRoutes.homeScreen,
    ),
  ];
}
