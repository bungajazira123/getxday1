import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PemesananController extends GetxController {
  final nameController = TextEditingController();

  // tanggal pesan
  final selectedDate = DateTime.now().obs;
  String get formattedDate =>
      DateFormat('dd/MM/yyyy').format(selectedDate.value);

  // pilihan makanan
  final makanan = {
    'Bakso': 5000,
    'Nasi Goreng': 15000,
    'Ayam Penyet': 20000,
    'Mie Goreng': 12000,
    'Sate': 18000,
    'Es Teh': 5000,
    'Es Jeruk': 7000,
    'Es Campur': 10000,
    'Teh Botol': 8000,
    'Kopi': 15000,
  };

  final selectedMakanan = ''.obs;
  final jumlah = 1.obs;

  // hitung total harga
  int get totalHarga {
    if (selectedMakanan.value == '') return 0;
    final harga = makanan[selectedMakanan.value] ?? 0;
    return harga * jumlah.value;
  }

  // hitung diskon
  double get diskon {
    if (totalHarga > 25000) {
      return 0.10; // 10%
    } else if (totalHarga > 15000) {
      return 0.05; // 5%
    }
    return 0.0;
  }

  // hitung total setelah diskon
  double get totalSetelahDiskon {
    return totalHarga - (totalHarga * diskon);
  }

  // pilih tanggal
  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;
    }
  }

  void clearForm() {
    nameController.clear();
    selectedMakanan.value = '';
    jumlah.value = 1;
    selectedDate.value = DateTime.now();
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
