import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomeView'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed("/counter"),
              child: const Text('Counter Page'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/formulir"),
              child: const Text('Formulir Page'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/pemesanan"),
              child: const Text('Pemesanan Page'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/post"),
              child: const Text('Post Page'),
            ),
             const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/album"),
              child: const Text('Album Page'),
            ),
          ],
        ),
      ),
    );
  }
}
