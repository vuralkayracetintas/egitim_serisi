import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../constants/app_colors.dart';
import '../models/urunler.dart';
import '../providers/sepet_provider.dart';
import '../widgets/custom_scaffold.dart';
import '../widgets/urun_fiyati.dart';
import '../widgets/urun_gorseli.dart';
import '../widgets/urun_puani.dart';

class UrunDetay extends StatelessWidget {
  const UrunDetay({super.key, required this.urun});
  final Urunler urun;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Container(
                          height: (MediaQuery.sizeOf(context).height * .35)
                              .clamp(190, 350),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.inset,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: UrunGorseli(urun: urun),
                        ),
                        const SizedBox(height: 20),
                        const Divider(color: AppColors.border),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Kategori',
                                      style: TextStyle(color: AppColors.muted),
                                    ),
                                    Text(
                                      urun.kategori,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 40,
                                child: VerticalDivider(color: AppColors.border),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    const Text(
                                      'Ürün puanı',
                                      style: TextStyle(color: AppColors.muted),
                                    ),
                                    UrunPuani(puan: urun.puan),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.border),
                        const SizedBox(height: 24),
                        Text(
                          urun.urunAdi,
                          style: const TextStyle(
                            fontFamily: 'Unbounded',
                            fontWeight: FontWeight.w900,
                            fontSize: 26,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          urun.aciklama,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),
                        UrunFiyati(fiyat: urun.fiyat),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    onPressed: () {
                      context.read<SepetProvider>().sepeteEkle(urun);
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Sepete Ekle',
                      style: TextStyle(
                        fontFamily: 'Unbounded',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
