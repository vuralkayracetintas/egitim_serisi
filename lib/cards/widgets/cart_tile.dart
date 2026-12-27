import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

import '../models/cart.dart';
import 'cart_amount.dart';
import 'cart_product_row.dart';

class CartTile extends StatelessWidget {
  const CartTile({
    super.key,
    required this.cart,
    this.initiallyExpanded = false,
  });

  final Cart cart;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surface,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        shape: const Border(),
        collapsedShape: const Border(),
        textColor: AppColors.text,
        iconColor: AppColors.primary,
        collapsedIconColor: AppColors.muted,
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Wrap(
          spacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Sepet #${cart.id}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Text(
              'Kullanıcı #${cart.userId}',
              style: const TextStyle(fontSize: 13, color: AppColors.muted),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${cart.totalProducts} ürün çeşidi  •  ${cart.totalQuantity} adet',
              style: const TextStyle(color: AppColors.muted, fontSize: 13),
            ),
            const SizedBox(height: 8),
            CartAmount(
              total: cart.total,
              discountedTotal: cart.discountedTotal,
              highlighted: true,
            ),
          ],
        ),
        children: [
          for (final product in cart.products) CartProductRow(product: product),
        ],
      ),
    );
  }
}
