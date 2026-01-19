import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/app_colors.dart';
import 'package:sibena_web/core/theme/spacing.dart';

class SeverityBadge extends StatelessWidget {
  final String level;

  const SeverityBadge({super.key, required this.level});

  Color _textColor() {
    switch (level) {
      case 'Berat':
        return AppColors.berat;
      case 'Sedang':
        return AppColors.sedang;
      default:
        return AppColors.ringan;
    }
  }

  Color _bgColor() {
    switch (level) {
      case 'Berat':
        return AppColors.beratBg;
      case 'Sedang':
        return AppColors.sedangBg;
      default:
        return AppColors.ringanBg;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.sm,
        vertical: Spacing.xs,
      ),
      decoration: BoxDecoration(
        color: _bgColor(),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        level,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: _textColor(),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
