import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/app_colors.dart';

class AppSnackbar {
  static void success(BuildContext context, String message) {
    _show(
      context,
      message,
      AppColors.ringan,
    );
  }

  static void warning(BuildContext context, String message) {
    _show(
      context,
      message,
      AppColors.sedang,
    );
  }

  static void error(BuildContext context, String message) {
    _show(
      context,
      message,
      AppColors.berat,
    );
  }

  static void _show(
    BuildContext context,
    String message,
    Color color,
  ) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
