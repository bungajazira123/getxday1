import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pemesanan_controller.dart';
import 'pemesanan_view.dart';

class PemesananOutputView extends StatelessWidget {
  const PemesananOutputView({super.key});

  @override
  Widget build(BuildContext context) {
    final PemesananController pemesanan = Get.find<PemesananController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Output Pemesanan'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Nama: ${pemesanan.nameController.text}"),
              const SizedBox(height: 10),
              Text("Tanggal Pesan: ${pemesanan.formattedDate}"),
              const SizedBox(height: 10),
              Text("Makanan: ${pemesanan.selectedMakanan.value}"),
              const SizedBox(height: 10),
              Text("Jumlah: ${pemesanan.jumlah.value}"),
              const SizedBox(height: 10),
              Text("Total Harga: Rp ${pemesanan.totalHarga}"),
              const SizedBox(height: 10),
              Text("Diskon: ${(pemesanan.diskon * 100).toStringAsFixed(0)}%"),
              const SizedBox(height: 10),
              Text(
                  "Total Bayar: Rp ${pemesanan.totalSetelahDiskon.toStringAsFixed(0)}"),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    pemesanan.clearForm();
                    Get.off(() => PemesananView());
                  },
                  child: const Text("Kembali"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
