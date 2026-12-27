import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../constants/app_colors.dart';
import '../providers/sepet_provider.dart';

class SepetRozeti extends StatelessWidget {
  const SepetRozeti({super.key});

  @override
  Widget build(BuildContext context) {
    final adet = context.select<SepetProvider, int>((sepet) => sepet.adet);
    return Badge(
      backgroundColor: AppColors.primary,
      textColor: AppColors.onPrimary,
      label: Text('$adet'),
      child: const Icon(Icons.shopping_basket_outlined),
    );
  }
}
