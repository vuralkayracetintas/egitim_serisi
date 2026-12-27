import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/cards/cards.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uludağ Eğitim',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          surface: AppColors.surface,
          onSurface: AppColors.text,
        ),
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
      ),
      home: const CartsPage(),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   void _azalt(){
//     setState(() {
//       _counter--;
//     });
//   }



//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         // backgroundColor: Theme.of(context).colorScheme.inversePrimary,

//         leading: CustomIcon(
//           iconPath: Icons.arrow_back,
//           onPressed: () {
//             print('Geri butonuna basıldı');
//           },
//           iconSize: IconSizes.medium,
//         ),

//         centerTitle: true,
//         title: Text(widget.title),
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(bottom: Radius.circular(20.0)),
//         ),
//       ),
//       body: Center(
//         child: Column(
//           children: [
//             Text('DATA'),
//             SizedBox(height: 20),
//             Text('DATA'),
//             SizedBox(height: 20),
//             Text('DATA'),
//             SizedBox(height: 20,width: 20,
//             child: Container(height: 20, width: 20, color: Colors.red,),
//             ),
//             Text('DATA'),
//             Row(
//               spacing: 10,
//               mainAxisAlignment: .center,
//               children: [
//                 IconContainerButton(
//                   icons: Icons.person,
//                   colorName: Colors.red,
//                   onTap: () => print('Person button clicked'),
//                 ),
//                 IconContainerButton(
//                   icons: Icons.settings,
//                   colorName: Colors.blue,
//                   onTap: () {
                    
//                     print('Settings page');
//                   },
//                 ),
//                 IconContainerButton(
//                   icons: Icons.list,
//                   colorName: Colors.green,
//                   onTap: () => print('Buton '),
//                 ),
//               ],
//             ),
//             Text('DATA'),
//             Text('DATA'),
//             Text('DATA'),
//             Text('DATA'),
//             Text('DATA'),
//             Text('DATA'),

//             Text(
//               'SAYAC : $_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             )
//           ],
//         ),
//         // child: Column(
//         //   mainAxisAlignment: .center,
//         //   children: [
//         //     const Text('You have pushed the button this many times:'),
//         //     Text(
//         //       '$_counter',
//         //       style: Theme.of(context).textTheme.headlineMedium,
//         //     ),
//         //     CustomIcon(
//         //       iconPath: Icons.arrow_back,
//         //       onPressed: () {
//         //         print('Geri butonuna basıldı');
//         //       },
//         //       // iconSize: IconSizes.sma,
//         //     ),
//         //     CustomIcon(
//         //       iconPath: Icons.favorite,
//         //       onPressed: () {
//         //         print('Favorite button pressed');
//         //       },
//         //       iconSize: IconSizes.medium,
//         //     ),
//         //     CustomIcon(
//         //       iconPath: Icons.favorite,
//         //       onPressed: () {
//         //         print('Favorite button pressed');
//         //       },
//         //       iconSize: IconSizes.large,
//         //     ),
//         //     CustomIcon(
//         //       iconPath: Icons.favorite,
//         //       onPressed: () {
//         //         print('Favorite button pressed');
//         //       },
//         //       iconSize: 30,
//         //     ),
//         //     TextField()
//         //   ],
//         // ),
//       ),
//       floatingActionButton: Row(
//         spacing: 10,
//         mainAxisAlignment: .end,
//         children: [
//         FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Buton Arttirma ',
//         // child: const Icon(Icons.add),
//         child: Text('Arttir'),
//       ),
//         FloatingActionButton(
//         onPressed: _azalt,
//         tooltip: 'Buton Azaltma',
//         // child: const Icon(Icons.add),
//         child: Text('Azalt'),
//       )
//       ],),
//     );
//   }
// }

// class IconContainerButton extends StatelessWidget {
//   const new({
//     super.key,
//     required this.icons,
//     required this.colorName,
//     required this.onTap,
//   });

//   final IconData icons;
//   final Color colorName;
//   final void Function()? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(height: 30, width: 30,
//       decoration: BoxDecoration(
//          color: colorName,
//          borderRadius: BorderRadius.circular(20)
//       ),child: Icon(icons),
//       ),
//     );
//   }
// }

// class CustomIcon extends StatelessWidget {
//   const CustomIcon({
//     super.key,
//     required this.iconPath,
//     required this.onPressed,
//     this.iconSize = IconSizes.small,
//   });
//   final IconData iconPath;
//   final void Function()? onPressed;
//   final double iconSize;

//   @override
//   Widget build(BuildContext context) {
//     return IconButton(
//       icon: Icon(iconPath),
//       onPressed: onPressed,
//       iconSize: iconSize,
//     );
//   }
// }

// class IconSizes {
//   static const double small = 18.0;
//   static const double medium = 24.0;
//   static const double large = 32.0;
// }







