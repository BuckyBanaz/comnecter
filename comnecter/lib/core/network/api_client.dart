import 'package:get/get.dart';
import '../utils/constants.dart';

class ApiClient extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = Constants.baseUrl;
    httpClient.timeout = const Duration(seconds: 15);
    
    // Add interceptors
    httpClient.addRequestModifier<dynamic>((request) {
      // You can add headers here like Authentication tokens
      request.headers['Accept'] = 'application/json';
      return request;
    });

    httpClient.addResponseModifier((request, response) {
      // Handle global errors here
      if (response.status.hasError) {
        // e.g. Log error or show snackbar
      }
      return response;
    });
    
    super.onInit();
  }
}
