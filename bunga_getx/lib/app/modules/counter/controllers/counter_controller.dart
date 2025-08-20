import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  // ukuran font awal
  var fontSize = 20.0.obs;

  // tambah ukuran font
  void increment() {
    if (fontSize.value < 50) {
      fontSize.value++;
    } else {
      Get.snackbar(
        'STOP',
        'Maksimal ukuran font 50',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: const Icon(Icons.warning, color: Colors.white),
      );
    }
  }

  // kurang ukuran font
  void decrement() {
    if (fontSize.value > 10) {
      fontSize.value--;
    } else {
      Get.snackbar(
        'STOP',
        'Minimal ukuran font 10',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        icon: const Icon(Icons.info, color: Colors.white),
      );
    }
  }
}
