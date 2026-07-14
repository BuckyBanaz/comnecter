import 'package:get/get.dart';
import '../../discover/controllers/discover_controller.dart';
import '../../chat_list/controllers/chat_list_controller.dart';

class DashboardController extends GetxController {
  final RxInt tabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize child controllers if needed, though they can be lazy loaded
    Get.lazyPut(() => DiscoverController());
    Get.lazyPut(() => ChatListController());
  }

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}
