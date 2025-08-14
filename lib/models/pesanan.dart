import 'menu.dart';

class Pesanan {
  final Menu menu;
  int jumlah;

  Pesanan({required this.menu, required this.jumlah});

  double get totalHarga => menu.harga * jumlah;
}
