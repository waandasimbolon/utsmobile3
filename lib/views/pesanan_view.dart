import 'package:flutter/material.dart';
import 'package:utsmobile/views/checkout_view.dart';
import '../models/pesanan.dart';

class PesananView extends StatefulWidget {
  final List<Pesanan> keranjang;
  const PesananView({super.key, required this.keranjang});

  @override
  State<PesananView> createState() => _PesananViewState();
}

class _PesananViewState extends State<PesananView> {
  double get totalHargaPesanan =>
      widget.keranjang.fold(0, (sum, item) => sum + item.totalHarga);

  int get totalJumlahPesanan =>
      widget.keranjang.fold(0, (sum, item) => sum + item.jumlah);

  void tambahJumlah(int index) {
    setState(() {
      widget.keranjang[index].jumlah++;
    });
  }

  void kurangiJumlah(int index) {
    setState(() {
      if (widget.keranjang[index].jumlah > 1) {
        widget.keranjang[index].jumlah--;
      } else {
        widget.keranjang.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesanan')),
      body: widget.keranjang.isEmpty
          ? const Center(
              child: Text(
                'Keranjang kosong',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: widget.keranjang.length,
                    itemBuilder: (context, index) {
                      final pesanan = widget.keranjang[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              // Gambar menu
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  pesanan.menu.gambar,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Nama & harga
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pesanan.menu.nama,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Rp ${pesanan.menu.harga.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.grey),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Total: Rp ${pesanan.totalHarga.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              // Tombol tambah & kurang
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle),
                                    color: Colors.redAccent,
                                    iconSize: 28,
                                    onPressed: () => kurangiJumlah(index),
                                  ),
                                  Text(
                                    pesanan.jumlah.toString(),
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle),
                                    color: Colors.green,
                                    iconSize: 28,
                                    onPressed: () => tambahJumlah(index),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Ringkasan total
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey.shade50,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, -2),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Item: $totalJumlahPesanan',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Total Harga: Rp ${totalHargaPesanan.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          backgroundColor: Colors.blue,
                        ),
                        icon: const Icon(Icons.payment, color: Colors.white),
                        label: const Text(
                          'Checkout',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutView(
                                pesanan: widget.keranjang),
                            ),
                          );

                          if (result == true) {
                            setState(() {
                              widget.keranjang.clear();
                            });
                          }
                      
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
