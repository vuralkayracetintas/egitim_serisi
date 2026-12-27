import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../constants/app_colors.dart';
import '../models/katalog_secimleri.dart';
import '../providers/urun_provider.dart';
import 'sepet_rozeti.dart';

class KatalogMenu extends StatelessWidget {
  const KatalogMenu({super.key, required this.sekmeAc});

  final ValueChanged<KatalogSekmesi> sekmeAc;

  @override
  Widget build(BuildContext context) {
    final seciliSekme = context.select<UrunProvider, KatalogSekmesi>(
      (katalog) => katalog.seciliSekme,
    );
    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.menuShadow,
                  blurRadius: 18,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: NavigationBarTheme(
              data: const NavigationBarThemeData(
                iconTheme: WidgetStatePropertyAll(
                  IconThemeData(size: 22, color: AppColors.menuContent),
                ),
              ),
              child: NavigationBar(
                height: 74,
                elevation: 0,
                backgroundColor: AppColors.menuBackground,
                indicatorColor: AppColors.menuIndicator,
                indicatorShape: const StadiumBorder(),
                labelPadding: const EdgeInsets.only(top: 4),
                labelTextStyle: const WidgetStatePropertyAll(
                  TextStyle(fontSize: 12, color: AppColors.menuContent),
                ),
                selectedIndex: seciliSekme.index,
                onDestinationSelected: (index) =>
                    sekmeAc(KatalogSekmesi.values[index]),
                destinations: [
                  const NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    label: 'Ana Sayfa',
                  ),
                  const NavigationDestination(
                    icon: Icon(Icons.storefront_outlined),
                    label: 'Mağaza',
                  ),
                  const NavigationDestination(
                    icon: Icon(Icons.favorite_border),
                    label: 'Favoriler',
                    tooltip: 'Favorilerim',
                  ),
                  const NavigationDestination(
                    icon: SepetRozeti(),
                    label: 'Sepetim',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
