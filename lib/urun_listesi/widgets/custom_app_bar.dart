import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.title, this.leading, this.actions});

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final button =
        leading ?? (Navigator.canPop(context) ? const BackButton() : null);
    return AppBar(
      toolbarHeight: preferredSize.height,
      backgroundColor: AppColors.scaffoldBackground,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      leadingWidth: 64,
      leading: button == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Center(
                child: Material(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(9),
                  child: button,
                ),
              ),
            ),
      titleSpacing: button == null ? 20 : 12,
      title: title,
      actionsPadding: const EdgeInsets.only(right: 16),
      actions: actions,
    );
  }
}
