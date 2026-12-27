


void main(){
  final fiyatlar = [100.5,200.2,300.22,400.6,500.99];
  double toplam = 0;
  

  for(final x in fiyatlar){
    toplam += x;
  }
  // print('Toplam Fiyat : ${toplam.toInt()}');



  for(int i = 10 ; i >= 3 ; i--){
    // print('$i. adim');
  }


  for(String meyveler in ['elma','armut','muz']){
    // print(meyveler);
  }

  for(int flutter = 1 ; flutter <=10 ; flutter ++ ){
    if(flutter % 2 == 0) continue;
    if(flutter > 7) break;
    // print('Flutter Sayisi : $flutter');


  }



  int sayac = 10;
  while(sayac >0){
    print('While Döngüsü : $sayac');
    sayac--;
  }

}