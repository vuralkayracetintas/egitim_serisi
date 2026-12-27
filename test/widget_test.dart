import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/urun_listesi.dart';
import 'package:uludag_egitim/urun_listesi/widgets/urun_karti.dart';

void main() {
  Future<void> katalogAc(
    WidgetTester tester, {
    Size boyut = const Size(390, 800),
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = boyut;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MaterialApp(home: UrunKatalogu()));
  }

  testWidgets('Yatay katalogdan son ürüne gidip sepete ekler', (tester) async {
    await katalogAc(tester);
    final urun = urunler.last;
    final fiyat = '${urun.fiyat} TL';
    expect(find.text('ÜRÜNLER'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text(urun.urunAdi),
      260,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(fiyat), findsOneWidget);
    await tester.tap(find.text(urun.urunAdi));
    await tester.pumpAndSettle();

    expect(find.byType(UrunDetay), findsOneWidget);
    expect(find.text(urun.urunAdi), findsOneWidget);
    expect(find.text(fiyat), findsOneWidget);
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Küçük ekranda detaydan geri dönünce sepet değişmez', (
    tester,
  ) async {
    await katalogAc(tester, boyut: const Size(320, 568));
    final ilkUrun = find.text(urunler.first.urunAdi);
    await tester.ensureVisible(ilkUrun);
    await tester.pumpAndSettle();
    await tester.tap(ilkUrun);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('ÜRÜNLER'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Arama, favoriler, hızlı ekleme ve sepet toplamı çalışır', (
    tester,
  ) async {
    await katalogAc(tester);
    await tester.enterText(find.byType(TextField), 'bulunmayan');
    await tester.pumpAndSettle();
    expect(find.text('Ürün bulunamadı.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'AKILLI SAAT');
    await tester.pumpAndSettle();
    expect(find.text('Akıllı Saat'), findsOneWidget);
    await tester.tap(find.byTooltip('Favorilere ekle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favoriler'));
    await tester.pumpAndSettle();
    expect(find.text('Akıllı Saat'), findsOneWidget);
    await tester.tap(find.byTooltip('Sepete ekle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('Toplam'), findsOneWidget);
    final toplam = find.widgetWithText(ListTile, 'Toplam');
    expect(
      find.descendant(of: toplam, matching: find.text('2000 TL')),
      findsOneWidget,
    );
  });

  testWidgets('Sepet ve favori değişikliklerinde ilgisiz kartlar korunur', (
    tester,
  ) async {
    await katalogAc(tester);
    await tester.pumpAndSettle();
    final kartlar = find.byType(UrunKarti);
    final ilk = tester.widget<UrunKarti>(kartlar.first);
    final ikinci = tester.widget<UrunKarti>(kartlar.at(1));

    await tester.tap(find.byTooltip('Sepete ekle').first);
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
    expect(tester.widget<UrunKarti>(kartlar.first), same(ilk));

    await tester.tap(find.byTooltip('Favorilere ekle').first);
    await tester.pumpAndSettle();
    expect(tester.widget<UrunKarti>(kartlar.first).favori, isTrue);
    expect(tester.widget<UrunKarti>(kartlar.at(1)), same(ikinci));
  });

  testWidgets('Sıralama en ucuz ürünü başa alır', (tester) async {
    await katalogAc(tester);
    await tester.tap(find.byTooltip('Sırala'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Önce en ucuz'));
    await tester.pumpAndSettle();
    expect(find.text('Akıllı Ampul').hitTestable(), findsOneWidget);
  });

  testWidgets('Alt menü sekme değiştirir ve sepet kapanınca mağazaya döner', (
    tester,
  ) async {
    await katalogAc(tester, boyut: const Size(360, 700));
    int secim() =>
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;
    expect(secim(), 0);
    await tester.tap(find.text('Mağaza'));
    await tester.pumpAndSettle();
    expect(secim(), 1);
    expect(find.byType(GridView), findsOneWidget);
    await tester.tap(find.byTooltip('Sepete ekle').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('Toplam'), findsOneWidget);
    await tester.tapAt(const Offset(10, 20));
    await tester.pumpAndSettle();
    expect(secim(), 1);
    await tester.tap(find.text('Favoriler'));
    await tester.pumpAndSettle();
    expect(secim(), 2);
    await tester.tap(find.text('Ana Sayfa'));
    await tester.pumpAndSettle();
    expect(secim(), 0);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Aşağı çekince Warp çalışır, arama ve sepet korunur', (
    tester,
  ) async {
    await katalogAc(tester);
    await tester.enterText(find.byType(TextField), 'klavye');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sepete ekle'));
    await tester.pumpAndSettle();

    final kontrol = tester
        .state<CustomRefreshIndicatorState>(find.byType(CustomRefreshIndicator))
        .controller;
    await tester.drag(find.text('Klavye'), const Offset(0, 230));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(kontrol.state, IndicatorState.loading);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.bySemanticsLabel('Ürünler yenileniyor'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(kontrol.state, IndicatorState.idle);
    expect(find.text('klavye'), findsOneWidget);
    expect(find.text('Klavye'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Yatay kaydırma ve kısa çekiş yenilemeyi başlatmaz', (
    tester,
  ) async {
    await katalogAc(tester);
    final kontrol = tester
        .state<CustomRefreshIndicatorState>(find.byType(CustomRefreshIndicator))
        .controller;
    await tester.drag(find.byType(ListView), const Offset(200, 0));
    await tester.pump(const Duration(milliseconds: 250));
    expect(kontrol.state, IndicatorState.idle);
    await tester.drag(find.text('ÜRÜNLER'), const Offset(0, 75));
    await tester.pumpAndSettle();
    expect(kontrol.state, IndicatorState.idle);
  });
}
