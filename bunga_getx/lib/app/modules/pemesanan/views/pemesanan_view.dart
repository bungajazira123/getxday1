import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pemesanan_controller.dart';
import 'pemesanan_output_view.dart';

class PemesananView extends GetView<PemesananController> {
  PemesananView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pemesanan Makanan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Nama Pemesan
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemesan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Dropdown Makanan
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: 'Pilih Makanan/Minuman',
                border: OutlineInputBorder(),
              ),
              items: controller.makanan.keys.map((menu) {
                return DropdownMenuItem(
                  value: menu,
                  child: Text('$menu (Rp ${controller.makanan[menu]})'),
                );
              }).toList(),
              onChanged: (value) {
                controller.selectedMakanan.value = value.toString();
              },
            ),
            const SizedBox(height: 16),

            // Jumlah
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (controller.jumlah.value > 1) {
                          controller.jumlah.value--;
                        }
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    Text(controller.jumlah.value.toString(),
                        style: const TextStyle(fontSize: 18)),
                    IconButton(
                      onPressed: () => controller.jumlah.value++,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                )),
            const SizedBox(height: 16),

            // Tanggal
            Obx(() => TextField(
                  readOnly: true,
                  controller: TextEditingController(
                    text: controller.formattedDate,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Pesan',
                    border: OutlineInputBorder(),
                  ),
                  onTap: () => controller.pickDate(),
                )),
            const SizedBox(height: 16),

            // Ringkasan Pesanan
            Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Total: Rp ${controller.totalHarga}"),
                    Text(
                        "Diskon: ${(controller.diskon * 100).toStringAsFixed(0)}%"),
                    Text(
                        "Bayar: Rp ${controller.totalSetelahDiskon.toStringAsFixed(0)}"),
                  ],
                )),
            const SizedBox(height: 24),

            // Tombol Submit
            ElevatedButton(
              onPressed: () => Get.to(() => PemesananOutputView()),
              child: const Text('Submit Pesanan'),
            ),
          ],
        ),
      ),
    );
  }
}
