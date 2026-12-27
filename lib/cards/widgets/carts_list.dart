import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

import '../providers/carts_provider.dart';
import 'cart_tile.dart';
import 'carts_status.dart';

class CartsList extends StatelessWidget {
  const CartsList({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CartsProvider>();
    final carts = state.carts;
    if (carts.isEmpty) {
      return const Center(child: CartsStatus());
    }

    return Column(
      children: [
        if (state.loadingFirstPage && state.loading)
          const LinearProgressIndicator(),
        if (state.loadingFirstPage && state.error != null) const CartsStatus(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: state.refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: carts.length + 2,
              itemBuilder: (_, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: 12,
                      children: [
                        const Text(
                          'DummyJSON',
                          style: TextStyle(color: AppColors.muted),
                        ),
                        Text('${carts.length} / ${state.total} sepet'),
                      ],
                    ),
                  );
                }
                if (index == carts.length + 1) {
                  if (state.loadingFirstPage &&
                      (state.loading || state.error != null)) {
                    return const SizedBox.shrink();
                  }
                  return const CartsStatus();
                }
                final cart = carts[index - 1];
                return CartTile(
                  key: PageStorageKey(cart.id),
                  cart: cart,
                  initiallyExpanded: index == 1,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
