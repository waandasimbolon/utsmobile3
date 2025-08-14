import 'package:flutter/material.dart';
import '../models/menu.dart';
import '../models/pesanan.dart';
import 'pesanan_view.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  List<Menu> daftarMenu = [
    Menu(gambar: 'lib/assets/images/esteh.jpeg', nama: 'Es teh', harga: 10000),
    Menu(gambar: 'lib/assets/images/bakso.jpeg', nama: 'Bakso', harga: 15000),
    Menu(gambar: 'lib/assets/images/nasigoreng.jpeg', nama: 'Nasi Goreng', harga: 25000),
  ];

  List<Pesanan> keranjang = [];

  void tambahKeKeranjang(Menu menu) {
    setState(() {
      var index = keranjang.indexWhere((p) => p.menu.nama == menu.nama);
      if (index != -1) {
        keranjang[index].jumlah++;
      } else {
        keranjang.add(Pesanan(menu: menu, jumlah: 1));
      }
    });
  }

  int get totalJumlahPesanan {
    return keranjang.fold(0, (sum, item) => sum + item.jumlah);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Menu Makanan',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PesananView(keranjang: keranjang),
                    ),
                  );
                  setState(() {}); // ini yang bikin refresh jumlah di keranjang
                },
              ),
              if (totalJumlahPesanan > 0)
                Positioned(
                  right: 8,
                  top: 3,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 15,
                      minHeight: 15,
                    ),
                    child: Text(
                      totalJumlahPesanan.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: daftarMenu.length,
        itemBuilder: (context, index) {
          final menu = daftarMenu[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => tambahKeKeranjang(menu),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                    child: Image.asset(
                      menu.gambar,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            menu.nama,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Rp ${menu.harga.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green, size: 28),
                    onPressed: () => tambahKeKeranjang(menu),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
