



import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/widgets/custom_app_bar.dart';

class CustomScaffold extends StatelessWidget {
  const CustomScaffold({super.key, this.body, this.fab,  this.appbar});
  final Widget? body;
  final Widget? fab;
  final PreferredSizeWidget? appbar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:appbar ?? CustomAppBar(),
      body: body,
      floatingActionButton: fab,
    );
  }
}