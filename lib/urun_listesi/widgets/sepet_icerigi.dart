import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/sepet_provider.dart';
import 'urun_fiyati.dart';
import 'urun_gorseli.dart';

class SepetIcerigi extends StatelessWidget {
  const SepetIcerigi({super.key});

  @override
  Widget build(BuildContext context) {
    final sepet = context.watch<SepetProvider>();
    final urunler = sepet.urunler;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Sepetim', style: Theme.of(context).textTheme.titleLarge),
          if (urunler.isEmpty)
            const Padding(
              padding: EdgeInsets.all(28),
              child: Text('Sepetiniz boş.'),
            )
          else ...[
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: urunler.length,
                itemBuilder: (context, index) {
                  final urun = urunler[index];
                  return ListTile(
                    leading: SizedBox.square(
                      dimension: 42,
                      child: UrunGorseli(urun: urun),
                    ),
                    title: Text(urun.urunAdi),
                    trailing: UrunFiyati(fiyat: urun.fiyat),
                  );
                },
              ),
            ),
            ListTile(
              title: const Text('Toplam'),
              trailing: UrunFiyati(fiyat: sepet.toplam),
            ),
          ],
        ],
      ),
    );
  }
}
