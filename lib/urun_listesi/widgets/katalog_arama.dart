import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/cards/cards.dart';

import '../constants/app_colors.dart';
import '../models/katalog_secimleri.dart';
import 'custom_app_bar.dart';

class KatalogArama extends StatelessWidget implements PreferredSizeWidget {
  const KatalogArama({
    super.key,
    required this.arama,
    required this.aramaDegisti,
    required this.siralama,
    required this.siralamaDegisti,
  });

  final TextEditingController arama;
  final VoidCallback aramaDegisti;
  final Siralama siralama;
  final ValueChanged<Siralama> siralamaDegisti;

  @override
  Size get preferredSize => const CustomAppBar().preferredSize;

  @override
  Widget build(BuildContext context) {
    return CustomAppBar(
      leading: IconButton(
        tooltip: 'API sepetleri',
        icon: const Icon(Icons.receipt_long_outlined, color: AppColors.primary),
        onPressed: () {
          FocusScope.of(context).unfocus();
          Navigator.push<void>(
            context,
            MaterialPageRoute(builder: (_) => const CartsPage()),
          );
        },
      ),
      title: TextField(
        controller: arama,
        textInputAction: TextInputAction.search,
        onChanged: (_) => aramaDegisti(),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.inset,
          hintText: 'Ürün ara...',
          hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(9),
            borderSide: BorderSide.none,
          ),
          suffixIcon: arama.text.isEmpty
              ? const Icon(Icons.search, size: 21)
              : IconButton(
                  tooltip: 'Aramayı temizle',
                  onPressed: () {
                    arama.clear();
                    aramaDegisti();
                  },
                  icon: const Icon(Icons.close),
                ),
        ),
      ),
      actions: [
        PopupMenuButton<Siralama>(
          tooltip: 'Sırala',
          icon: const Icon(Icons.tune_rounded),
          initialValue: siralama,
          onSelected: siralamaDegisti,
          itemBuilder: (_) => const [
            PopupMenuItem(value: Siralama.onerilen, child: Text('Önerilen')),
            PopupMenuItem(value: Siralama.artan, child: Text('Önce en ucuz')),
            PopupMenuItem(
              value: Siralama.azalan,
              child: Text('Önce en pahalı'),
            ),
          ],
        ),
      ],
    );
  }
}
