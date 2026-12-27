import 'package:flutter_test/flutter_test.dart';
import 'package:uludag_egitim/urun_listesi/urun_listesi.dart';

void main() {
  late UrunProvider katalog;

  setUp(() {
    katalog = UrunProvider(urunler);
    addTearDown(katalog.dispose);
  });

  test('Arama ve sıralama kaynak ürünlerin sırasını değiştirmez', () {
    katalog.ara('  AKILLI  ');
    katalog.sirala(Siralama.artan);
    final fiyatlar = katalog.sonuc.map((urun) => urun.fiyat).toList();
    expect(fiyatlar.length, greaterThan(1));
    expect(fiyatlar, orderedEquals(fiyatlar.toList()..sort()));
    katalog.sirala(Siralama.azalan);
    expect(
      katalog.sonuc.map((urun) => urun.fiyat),
      orderedEquals(fiyatlar.reversed),
    );
    katalog.ara('');
    katalog.sirala(Siralama.onerilen);
    expect(katalog.sonuc, orderedEquals(urunler));
  });

  test('Yenileme ve sepet açma favorileri ve aramayı korur', () {
    final urun = urunler.first;
    katalog.favoriDegistir(urun);
    katalog.sekmeSec(KatalogSekmesi.favoriler);
    katalog.ara(urun.urunAdi);
    katalog.sekmeSec(KatalogSekmesi.sepet);
    expect(katalog.seciliSekme, KatalogSekmesi.sepet);
    katalog.sepetiKapat();
    katalog.yenile(urunler);
    expect(katalog.seciliSekme, KatalogSekmesi.favoriler);
    expect(katalog.arama, urun.urunAdi);
    expect(katalog.sonuc, [urun]);
    katalog.favoriDegistir(urun);
    expect(katalog.sonuc, isEmpty);
    katalog.sekmeSec(KatalogSekmesi.magaza);
    expect(katalog.arama, isEmpty);
    expect(katalog.sonuc, orderedEquals(urunler));
  });

  test('Tekrar eklenen ürünler adede ve toplama ayrı ayrı yansır', () {
    final sepet = SepetProvider();
    addTearDown(sepet.dispose);
    final urun = urunler.first;
    final bildirimler = <int>[];
    sepet.addListener(() => bildirimler.add(sepet.adet));
    sepet.sepeteEkle(urun);
    sepet.sepeteEkle(urun);
    expect(bildirimler, [1, 2]);
    expect(sepet.toplam, urun.fiyat * 2);
    expect(() => sepet.urunler.clear(), throwsUnsupportedError);
  });
}
