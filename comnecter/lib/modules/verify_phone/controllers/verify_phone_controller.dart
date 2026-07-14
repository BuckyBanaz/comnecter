import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyPhoneController extends GetxController {
  // Focus nodes and controllers for the 6 OTP boxes
  final List<TextEditingController> otpControllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  // Using RxInt to track which index is currently focused to update its styling
  final RxInt focusedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Simulate setting the first box with a value '4' just to match Figma design
    // You can remove this in actual implementation
    otpControllers[0].text = '4';
    
    // Add listeners to track focus
    for (int i = 0; i < 6; i++) {
      focusNodes[i].addListener(() {
        if (focusNodes[i].hasFocus) {
          focusedIndex.value = i;
        }
      });
    }
  }

  @override
  void onClose() {
    for (var controller in otpControllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.onClose();
  }

  void onVerify() {
    // Verification logic here
  }
}
