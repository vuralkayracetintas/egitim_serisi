import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/urunler.dart';

class SepetProvider extends ChangeNotifier {
  final _urunler = <Urunler>[];

  UnmodifiableListView<Urunler> get urunler => UnmodifiableListView(_urunler);
  int get adet => _urunler.length;
  int get toplam => _urunler.fold(0, (tutar, urun) => tutar + urun.fiyat);

  void sepeteEkle(Urunler urun) {
    _urunler.add(urun);
    notifyListeners();
  }
}
