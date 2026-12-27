


class Urun{
  final String adi;
  final double fiyat;

  Urun(this.adi,this.fiyat);
}

class Araba {
  final String marka;
  final int yil;
  final String? renk;
  int hiz =0;

  Araba({required this.marka, required this.yil,this.renk});


  void hizlan(int artis){
    hiz += artis;
  }

  void yavasHizlan(){
    hiz += 10;
  }
}


void main(){
  final urun1 = Urun("Elma", 10.5);
  final urun2 = Urun("Armut", 20.5);

  final araba1 = Araba(marka: "BMW", yil: 2020,renk: "Kirmizi");
final araba2 = Araba(marka: "Mercedes", yil: 2021);
// araba1.hizlan(50);
araba1.yavasHizlan();
print('Araba1 Hizi : ${araba1.hiz}');




//   print('''
//   Araba Adi : ${araba1.marka}
//   Araba Yil : ${araba1.yil}
//   Araba Renk : ${araba1.renk ?? "Renk Belirtilmedi"}
// ''');
  
}