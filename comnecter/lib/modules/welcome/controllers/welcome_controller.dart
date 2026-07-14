import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class WelcomeController extends GetxController {
  // Navigation logics
  void navigateToLogin() {
    // Get.toNamed(Routes.login); // Login screen is not created yet
  }

  void navigateToSignup() {
    Get.toNamed(Routes.signup);
  }
}
