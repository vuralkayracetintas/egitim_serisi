import 'package:flutter/widgets.dart' show IconData;

class Urunler {
  final String urunAdi;
  final String aciklama;
  final int fiyat;
  final IconData icon;
  final String gorsel;
  final String kategori;
  final int puan;

  const Urunler({
    required this.urunAdi,
    required this.aciklama,
    required this.fiyat,
    required this.icon,
    required this.gorsel,
    required this.kategori,
    required this.puan,
  });
}
