import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/carts_provider.dart';

class CartsStatus extends StatelessWidget {
  const CartsStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CartsProvider>();
    if (state.loading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: CircularProgressIndicator(
            semanticsLabel: 'Sepetler yükleniyor',
          ),
        ),
      );
    }
    if (state.error != null || state.carts.isEmpty) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Text(state.error ?? 'Henüz sepet yok.', textAlign: TextAlign.center),
          FilledButton.icon(
            onPressed: state.retry,
            icon: const Icon(Icons.refresh),
            label: Text(state.error == null ? 'Yenile' : 'Tekrar dene'),
          ),
        ],
      );
    }
    if (!state.hasMore) return const SizedBox.shrink();
    return OutlinedButton(
      onPressed: state.loadMore,
      child: const Text('Daha fazla yükle'),
    );
  }
}
