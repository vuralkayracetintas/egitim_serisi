import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class UrunPuani extends StatelessWidget {
  const UrunPuani({super.key, required this.puan});

  final int puan;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '5 üzerinden $puan yıldız',
      child: Row(
        spacing: 2,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          5,
          (i) => Icon(
            i < puan ? Icons.star_rounded : Icons.star_border_rounded,
            color: AppColors.primary,
            size: 18,
          ),
        ),
      ),
    );
  }
}
