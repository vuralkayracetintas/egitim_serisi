import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class KatalogBasligi extends StatelessWidget {
  const KatalogBasligi({
    super.key,
    required this.baslik,
    required this.aciklama,
    required this.sloganGoster,
    required this.oklariGoster,
    required this.onceki,
    required this.sonraki,
  });

  final String baslik;
  final String aciklama;
  final bool sloganGoster;
  final bool oklariGoster;
  final VoidCallback onceki;
  final VoidCallback sonraki;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sloganGoster) const _Slogan(),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 20, 8, 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      aciklama,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        baslik,
                        style: const TextStyle(
                          fontFamily: 'Unbounded',
                          fontWeight: FontWeight.w900,
                          fontSize: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (oklariGoster) ...[
                IconButton(
                  tooltip: 'Önceki ürün',
                  onPressed: onceki,
                  icon: const Icon(Icons.chevron_left),
                ),
                IconButton(
                  tooltip: 'Sonraki ürün',
                  onPressed: sonraki,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Slogan extends StatelessWidget {
  const _Slogan();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text.rich(
          TextSpan(
            text: 'YENİ NESİL\nTEKNOLOJİ\n',
            children: [
              TextSpan(
                text: 'BURADA',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
          style: TextStyle(
            fontFamily: 'Unbounded',
            fontSize: 40,
            fontWeight: FontWeight.w900,
            height: 1.14,
            wordSpacing: 5,
          ),
        ),
      ),
    );
  }
}
