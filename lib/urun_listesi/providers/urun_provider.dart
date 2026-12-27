import 'package:flutter/foundation.dart';

import '../models/katalog_secimleri.dart';
import '../models/urunler.dart';

class UrunProvider extends ChangeNotifier {
  UrunProvider(List<Urunler> urunler) : _urunler = List.unmodifiable(urunler);

  List<Urunler> _urunler;
  final _favoriler = <Urunler>{};
  String _arama = '';
  Siralama _siralama = Siralama.onerilen;
  KatalogSekmesi _sekme = KatalogSekmesi.anaSayfa;
  bool _sepetAcik = false;

  String get arama => _arama;
  Siralama get siralama => _siralama;
  KatalogSekmesi get sekme => _sekme;
  KatalogSekmesi get seciliSekme => _sepetAcik ? KatalogSekmesi.sepet : _sekme;

  bool favoriMi(Urunler urun) => _favoriler.contains(urun);

  String _aramaMetni(String metin) =>
      metin.trim().replaceAll('İ', 'i').toLowerCase().replaceAll('ı', 'i');

  List<Urunler> get sonuc {
    final sorgu = _aramaMetni(_arama);
    final liste = _urunler.where((urun) {
      if (_sekme == KatalogSekmesi.favoriler && !favoriMi(urun)) return false;
      return _aramaMetni(urun.urunAdi).contains(sorgu);
    }).toList();
    if (_siralama == Siralama.artan) {
      liste.sort((a, b) => a.fiyat.compareTo(b.fiyat));
    } else if (_siralama == Siralama.azalan) {
      liste.sort((a, b) => b.fiyat.compareTo(a.fiyat));
    }
    return liste;
  }

  void ara(String metin) {
    if (_arama == metin) return;
    _arama = metin;
    notifyListeners();
  }

  void sirala(Siralama deger) {
    if (_siralama == deger) return;
    _siralama = deger;
    notifyListeners();
  }

  void favoriDegistir(Urunler urun) {
    if (!_favoriler.add(urun)) _favoriler.remove(urun);
    notifyListeners();
  }

  void sekmeSec(KatalogSekmesi yeniSekme) {
    _sepetAcik = yeniSekme == KatalogSekmesi.sepet;
    if (!_sepetAcik) {
      _sekme = yeniSekme;
      _arama = '';
    }
    notifyListeners();
  }

  void sepetiKapat() {
    _sepetAcik = false;
    notifyListeners();
  }

  void yenile(List<Urunler> urunler) {
    _urunler = List.unmodifiable(urunler);
    _favoriler.retainAll(_urunler);
    notifyListeners();
  }
}
