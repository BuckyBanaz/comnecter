import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/welcome/views/welcome_screen.dart';
import '../modules/welcome/bindings/welcome_binding.dart';
import '../modules/signup/views/signup_screen.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/verify_phone/views/verify_phone_screen.dart';
import '../modules/verify_phone/bindings/verify_phone_binding.dart';
import '../modules/dashboard/views/dashboard_screen.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';

class AppPages {
  static const initial = Routes.dashboard; // Temporary, to show dashboard first

  static final routes = [
    GetPage(
      name: Routes.welcome,
      page: () => const WelcomeScreen(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: Routes.signup,
      page: () => const SignupScreen(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: Routes.verifyPhone,
      page: () => const VerifyPhoneScreen(),
      binding: VerifyPhoneBinding(),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardScreen(),
      binding: DashboardBinding(),
    ),
  ];
}
