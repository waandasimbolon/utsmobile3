import 'package:flutter/material.dart';
import '../models/pesanan.dart';

class CheckoutView extends StatelessWidget {
  final List<Pesanan> pesanan;
  const CheckoutView({super.key, required this.pesanan});

  double get totalHarga =>
      pesanan.fold(0, (sum, item) => sum + item.totalHarga);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ringkasan Pesanan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: pesanan.length,
                itemBuilder: (context, index) {
                  final item = pesanan[index];
                  return ListTile(
                    leading: Image.asset(item.menu.gambar, width: 50, height: 50),
                    title: Text(item.menu.nama),
                    subtitle: Text(
                      '${item.jumlah} x Rp ${item.menu.harga.toStringAsFixed(0)}',
                    ),
                    trailing: Text(
                      'Rp ${item.totalHarga.toStringAsFixed(0)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            Text(
              'Total Harga: Rp ${totalHarga.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
              icon: const Icon(Icons.check_circle, color: Colors.white),
              label: const Text('Selesaikan Pesanan',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              onPressed: () {
                // Kosongkan keranjang & kembali ke halaman utama
                Navigator.pop(context, true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pesanan berhasil dibuat!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
