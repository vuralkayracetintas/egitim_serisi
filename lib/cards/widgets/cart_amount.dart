import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

import '../utils/cart_format.dart';

class CartAmount extends StatelessWidget {
  const CartAmount({
    super.key,
    required this.total,
    required this.discountedTotal,
    this.highlighted = false,
  });

  final double total;
  final double discountedTotal;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          cartPrice(discountedTotal),
          style: TextStyle(
            fontSize: highlighted ? 19 : 15,
            fontWeight: FontWeight.w700,
            color: highlighted ? AppColors.primary : AppColors.text,
          ),
        ),
        if (total > discountedTotal)
          Text(
            cartPrice(total),
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 13,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}
