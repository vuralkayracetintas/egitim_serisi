import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

import '../models/cart_product.dart';
import '../utils/cart_format.dart';
import 'cart_amount.dart';
import 'product_thumbnail.dart';

class CartProductRow extends StatelessWidget {
  const CartProductRow({super.key, required this.product});

  final CartProduct product;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          spacing: 12,
          children: [
            ProductThumbnail(url: product.thumbnail),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Wrap(
                    spacing: 10,
                    children: [
                      Text(
                        '${product.quantity} × ${cartPrice(product.price)}',
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 13,
                        ),
                      ),
                      if (product.discountPercentage > 0)
                        Text(
                          '${cartDiscount(product.discountPercentage)} indirim',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                  CartAmount(
                    total: product.total,
                    discountedTotal: product.discountedTotal,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
