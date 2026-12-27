import 'package:material_ui/material_ui.dart';

import '../models/urunler.dart';

class UrunGorseli extends StatelessWidget {
  const UrunGorseli({super.key, required this.urun});

  final Urunler urun;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      urun.gorsel,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => Icon(urun.icon, size: 40),
    );
  }
}
