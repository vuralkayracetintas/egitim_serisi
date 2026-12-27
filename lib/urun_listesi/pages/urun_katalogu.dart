import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/urun_verileri.dart';
import '../models/katalog_secimleri.dart';
import '../models/urunler.dart';
import '../providers/sepet_provider.dart';
import '../providers/urun_provider.dart';
import '../widgets/katalog_arama.dart';
import '../widgets/katalog_basligi.dart';
import '../widgets/katalog_menu.dart';
import '../widgets/sepet_icerigi.dart';
import '../widgets/urun_karti.dart';
import '../widgets/warp_indicator.dart';
import 'urun_detay.dart';

class UrunKatalogu extends StatelessWidget {
  const UrunKatalogu({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UrunProvider(urunler)),
        ChangeNotifierProvider(create: (_) => SepetProvider()),
      ],
      child: const _KatalogIcerigi(),
    );
  }
}

class _KatalogIcerigi extends StatefulWidget {
  const _KatalogIcerigi();

  @override
  State<_KatalogIcerigi> createState() => _KatalogIcerigiState();
}

class _KatalogIcerigiState extends State<_KatalogIcerigi> {
  final arama = TextEditingController();
  final kartlar = ScrollController();

  @override
  void dispose() {
    arama.dispose();
    kartlar.dispose();
    super.dispose();
  }

  void basaDon() {
    if (kartlar.hasClients) kartlar.jumpTo(0);
  }

  Future<void> kataloguYenile() async {
    // Yerel ürünleri yeniden okurken Warp efektinin görünmesi için bekle.
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (mounted) context.read<UrunProvider>().yenile(urunler);
  }

  Future<void> sekmeAc(KatalogSekmesi yeniSekme) async {
    FocusScope.of(context).unfocus();
    final katalog = context.read<UrunProvider>();
    if (yeniSekme != KatalogSekmesi.sepet) {
      basaDon();
      arama.clear();
    }
    katalog.sekmeSec(yeniSekme);
    if (yeniSekme == KatalogSekmesi.sepet) {
      final sepet = context.read<SepetProvider>();
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (_) => ChangeNotifierProvider.value(
          value: sepet,
          child: const SepetIcerigi(),
        ),
      );
      if (mounted) katalog.sepetiKapat();
    }
  }

  void kaydir(double mesafe) {
    final konum = kartlar.position;
    kartlar.animateTo(
      (konum.pixels + mesafe).clamp(0.0, konum.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void detayAc(Urunler urun) {
    FocusScope.of(context).unfocus();
    final sepet = context.read<SepetProvider>();
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ChangeNotifierProvider.value(
          value: sepet,
          child: UrunDetay(urun: urun),
        ),
      ),
    );
  }

  Widget urunKarti(Urunler urun) {
    return Selector<UrunProvider, bool>(
      selector: (_, katalog) => katalog.favoriMi(urun),
      builder: (context, favori, _) => UrunKarti(
        urun: urun,
        favori: favori,
        favoriDegistir: () => context.read<UrunProvider>().favoriDegistir(urun),
        detayAc: () => detayAc(urun),
        sepeteEkle: () => context.read<SepetProvider>().sepeteEkle(urun),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final liste = context.select<UrunProvider, List<Urunler>>((p) => p.sonuc);
    final sekme = context.select<UrunProvider, KatalogSekmesi>((p) => p.sekme);
    final siralama = context.select<UrunProvider, Siralama>((p) => p.siralama);
    final sorgu = context.select<UrunProvider, String>((p) => p.arama);
    final magazaAcik = sekme == KatalogSekmesi.magaza;
    final genislik = MediaQuery.sizeOf(context).width;
    final kartGenisligi = (genislik * .56).clamp(205.0, 260.0);
    final araniyor = sorgu.trim().isNotEmpty;
    final anaSayfa = sekme == KatalogSekmesi.anaSayfa && !araniyor;
    final baslik = switch (sekme) {
      KatalogSekmesi.favoriler => 'FAVORİLERİM',
      KatalogSekmesi.magaza => 'MAĞAZA',
      _ => araniyor ? 'SONUÇLAR' : 'ÜRÜNLER',
    };
    final yaziPayi = (MediaQuery.textScalerOf(context).scale(16) - 16) * 6;
    return Scaffold(
      appBar: KatalogArama(
        arama: arama,
        aramaDegisti: () {
          basaDon();
          context.read<UrunProvider>().ara(arama.text);
        },
        siralama: siralama,
        siralamaDegisti: (deger) {
          basaDon();
          context.read<UrunProvider>().sirala(deger);
        },
      ),
      body: SafeArea(
        child: WarpIndicator(
          key: ValueKey(sekme),
          onRefresh: kataloguYenile,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KatalogBasligi(
                baslik: baslik,
                aciklama: anaSayfa && siralama == Siralama.onerilen
                    ? 'Öne çıkan'
                    : '${liste.length} ürün',
                sloganGoster:
                    anaSayfa && MediaQuery.viewInsetsOf(context).bottom == 0,
                oklariGoster:
                    !magazaAcik &&
                    liste.length * (kartGenisligi + 14) > genislik - 30,
                onceki: () => kaydir(-kartGenisligi - 14),
                sonraki: () => kaydir(kartGenisligi + 14),
              ),
              if (liste.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Text(
                    araniyor
                        ? 'Ürün bulunamadı.'
                        : 'Henüz favori ürününüz yok.',
                  ),
                )
              else if (magazaAcik)
                GridView.builder(
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: (genislik / 170).floor().clamp(1, 6),
                    mainAxisExtent: 282 + yaziPayi,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemCount: liste.length,
                  itemBuilder: (_, index) => urunKarti(liste[index]),
                )
              else
                SizedBox(
                  height: kartGenisligi + 110 + yaziPayi,
                  child: ListView.separated(
                    controller: kartlar,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    itemCount: liste.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (_, index) => SizedBox(
                      width: kartGenisligi,
                      child: urunKarti(liste[index]),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: KatalogMenu(sekmeAc: sekmeAc),
    );
  }
}
