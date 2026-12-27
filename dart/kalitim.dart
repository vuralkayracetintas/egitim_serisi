



class Hayvan{
  final String isim;
  Hayvan({required this.isim});

  void uyan(){
    // print('$isim uyuyor'); 
    print('$isim uyandi');
  }
}


class HayvanTuru extends Hayvan{
  HayvanTuru({required super.isim});
  @override
  void sesCikar() {
    print('$isim miyavliyor');
  }
}






 enum Durum { bekliyor, hazirlaniyor, tamamlandi}
 enum VeriDurumu {initial, loading, loaded, error}

void main(){
  // final kedi1 = HayvanTuru(isim: "Kedi");
  // final hayvan1 = Hayvan(isim: "Hayvan");
  // kedi1.sesCikar();
  // hayvan1.uyan();



Durum siparisDurumu = Durum.bekliyor;

String mesaj (Durum durum)=> switch(durum){
  Durum.bekliyor => "Siparisiniz beklemede birazdan basliyoruz",
  Durum.hazirlaniyor => "Siparisiniz hazirlaniyor",
  Durum.tamamlandi => "Siparisiniz tamamlandi",

};
print(mesaj(siparisDurumu));

}