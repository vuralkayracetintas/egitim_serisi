import 'package:material_ui/material_ui.dart';

class UrunFiyati extends StatelessWidget {
  const UrunFiyati({super.key, required this.fiyat});

  final int fiyat;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$fiyat TL',
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
    );
  }
}
