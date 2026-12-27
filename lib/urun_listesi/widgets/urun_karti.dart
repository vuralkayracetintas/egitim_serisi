import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../models/urunler.dart';
import 'urun_fiyati.dart';
import 'urun_gorseli.dart';
import 'urun_puani.dart';

class UrunKarti extends StatelessWidget {
  const UrunKarti({
    super.key,
    required this.urun,
    required this.favori,
    required this.favoriDegistir,
    required this.detayAc,
    required this.sepeteEkle,
  });

  final Urunler urun;
  final bool favori;
  final VoidCallback favoriDegistir;
  final VoidCallback detayAc;
  final VoidCallback sepeteEkle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: detayAc,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(child: UrunGorseli(urun: urun)),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    urun.kategori,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    urun.urunAdi,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 6),
                  UrunPuani(puan: urun.puan),
                  const SizedBox(height: 10),
                  UrunFiyati(fiyat: urun.fiyat),
                ],
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: IconButton.filled(
                tooltip: 'Sepete ekle',
                style: IconButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                onPressed: sepeteEkle,
                icon: const Icon(Icons.add),
              ),
            ),
            Positioned(
              bottom: 6,
              right: 6,
              child: IconButton(
                tooltip: favori ? 'Favorilerden çıkar' : 'Favorilere ekle',
                onPressed: favoriDegistir,
                color: favori ? AppColors.primary : AppColors.muted,
                icon: Icon(favori ? Icons.favorite : Icons.favorite_border),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
