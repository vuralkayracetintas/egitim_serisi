import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/urun_listesi/constants/app_colors.dart';

class ProductThumbnail extends StatelessWidget {
  const ProductThumbnail({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    const fallback = Icon(Icons.image_outlined, color: AppColors.inset);
    return Container(
      width: 62,
      height: 62,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.text,
        borderRadius: BorderRadius.circular(12),
      ),
      child: url.isEmpty
          ? fallback
          : Image.network(
              url,
              fit: BoxFit.contain,
              cacheWidth: 160,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}
