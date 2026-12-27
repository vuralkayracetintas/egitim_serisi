import 'dart:math' as math;

import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/foundation.dart' show AsyncCallback;
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// custom_refresh_indicator paketinin Warp örneğindeki dikey çekme efekti.
class WarpIndicator extends StatefulWidget {
  const WarpIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final AsyncCallback onRefresh;
  final Widget child;

  @override
  State<WarpIndicator> createState() => _WarpIndicatorState();
}

class _WarpIndicatorState extends State<WarpIndicator>
    with SingleTickerProviderStateMixin {
  final _indicator = IndicatorController();
  late final _warp = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void dispose() {
    _warp.dispose();
    _indicator.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hareketAzalt = MediaQuery.disableAnimationsOf(context);
    return CustomRefreshIndicator(
      controller: _indicator,
      onRefresh: widget.onRefresh,
      offsetToArmed: 150,
      trailingScrollIndicatorVisible: false,
      notificationPredicate: (bildirim) =>
          bildirim.depth == 0 && bildirim.metrics.axis == Axis.vertical,
      onStateChanged: (degisim) {
        if (degisim.newState == IndicatorState.loading && !hareketAzalt) {
          _warp.repeat();
        } else if (degisim.newState == IndicatorState.idle) {
          _warp.reset();
        }
      },
      autoRebuild: false,
      builder: (context, child, controller) => AnimatedBuilder(
        animation: Listenable.merge([controller, _warp]),
        child: ColoredBox(color: AppColors.scaffoldBackground, child: child),
        builder: (context, icerik) {
          final ilerleme = controller.value.clamp(0.0, 1.0);
          final zaman = _warp.value * 2 * math.pi;
          final titresim = Offset(math.sin(7 * zaman), math.sin(11 * zaman));
          return Semantics(
            liveRegion: controller.state.isLoading,
            label: controller.state.isLoading ? 'Ürünler yenileniyor' : null,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (ilerleme > 0) CustomPaint(painter: _Yildizlar(_warp.value)),
                Transform.translate(
                  offset: titresim * (hareketAzalt ? 0 : 3 * ilerleme),
                  child: Transform.scale(
                    scale: 1 - ilerleme * (hareketAzalt ? .08 : .25),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16 * ilerleme),
                      child: icerik,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(
          parent: ClampingWithOverscrollPhysics(state: _indicator),
        ),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: widget.child,
      ),
    );
  }
}

class _Yildizlar extends CustomPainter {
  const _Yildizlar(this.zaman);

  final double zaman;

  @override
  void paint(Canvas canvas, Size size) {
    final merkez = size.center(Offset.zero);
    final boya = Paint()..strokeCap = StrokeCap.round;
    canvas.clipRect(Offset.zero & size);
    canvas.drawColor(AppColors.inset, BlendMode.srcOver);

    // Her yıldız merkezden ekranın kenarına doğru hızlanır.
    for (var i = 0; i < 80; i++) {
      final aci = i * 2.4;
      final yon = Offset(math.cos(aci) * merkez.dx, math.sin(aci) * merkez.dy);
      final sure = (zaman + i * .137) % 1;
      final uzaklik = .6 + .85 * sure * sure;
      boya
        ..color = i % 6 == 0 ? AppColors.primary : AppColors.text
        ..strokeWidth = 1 + sure;
      canvas.drawLine(
        merkez + yon * uzaklik,
        merkez + yon * (uzaklik + .18 * sure),
        boya,
      );
    }
  }

  @override
  bool shouldRepaint(_Yildizlar eski) => eski.zaman != zaman;
}
