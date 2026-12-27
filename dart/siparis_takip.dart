


import 'package:material_ui/material_ui.dart';

enum SiparisDurumu { hazirlaniyor, yolda, teslimEdildi }

class Siparis{
  final String urunAdi;
  final SiparisDurumu durum;

  Siparis({required this.urunAdi,required this.durum});
}


String siparisMesaji(SiparisDurumu durum){
  return switch(durum){
    SiparisDurumu.hazirlaniyor => "Siparisiniz hazirlaniyor",
    SiparisDurumu.yolda => "Siparisiniz yolda,birazdan elinizde olacak",
    SiparisDurumu.teslimEdildi => "Siparisiniz teslim edildi, Afiyet Olsun",
  };
}

void main(){


List<Siparis> siparisListesi =[
  Siparis(urunAdi: "Elma", durum: SiparisDurumu.hazirlaniyor),
  Siparis(urunAdi: "Armut", durum: SiparisDurumu.yolda),
  Siparis(urunAdi: "Muz", durum: SiparisDurumu.teslimEdildi)
];

for (final siparis in siparisListesi){
print('Siparis Adi : ${siparis.urunAdi} - Siparis Durumu : ${siparisMesaji(siparis.durum)}');
}


}


class Colors{

  static Color mavi = Color.fromARGB(255, 31, 31, 174);
}


