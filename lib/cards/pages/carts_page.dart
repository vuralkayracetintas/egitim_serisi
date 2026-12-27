import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:uludag_egitim/urun_listesi/widgets/custom_app_bar.dart';
import 'package:uludag_egitim/urun_listesi/widgets/custom_scaffold.dart';

import '../providers/carts_provider.dart';
import '../services/carts_service.dart';
import '../widgets/carts_list.dart';

class CartsPage extends StatelessWidget {
  const CartsPage({super.key, this.createService = CartsService.new});

  final CartsService Function() createService;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartsProvider(createService())..refresh(),
      child: CustomScaffold(
        appbar: CustomAppBar(
          title: const Text(
            'Sepetler',
            style: TextStyle(
              fontFamily: 'Unbounded',
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          actions: [
            Consumer<CartsProvider>(
              builder: (_, state, _) => IconButton(
                tooltip: 'Yenile',
                onPressed: state.loading ? null : state.refresh,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: const CartsList(),
            ),
          ),
        ),
      ),
    );
  }
}
