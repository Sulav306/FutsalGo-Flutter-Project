import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../providers/navigation_provider.dart';

/// The recurring header used on Explore / Bookings / Admin:
/// logo (or back arrow) + title, a notification bell, and an avatar.
class FutsalGoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FutsalGoAppBar({
    super.key,
    this.title = 'FutsalGo',
    this.showBackButton = false,
    this.titleColor,
  });

  final String title;
  final bool showBackButton;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBackButton
          ? IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        onPressed: () => Navigator.of(context).maybePop(),
      )
          : null,
      title: Text(
        title,
        style: AppTextStyles.logo.copyWith(color: titleColor ?? AppColors.primary),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: AppColors.textPrimary),
                  onPressed: () => context.read<NavigationProvider>().setIndex(4),
        ),
        const Padding(
          padding: EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.surfaceElevated,
            child: Icon(Icons.person, size: 18, color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
