import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/app_colors.dart';
import 'package:sibena_web/core/theme/spacing.dart';
import 'package:sibena_web/features/bencana/models/bencana_model.dart';

class BencanaCard extends StatelessWidget {
  final Bencana b;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final bool compact;

  const BencanaCard({
    super.key,
    required this.b,
    this.onTap,
    this.onEdit,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Card(
        elevation: 1.5,
        margin: EdgeInsets.symmetric(
          horizontal: compact ? Spacing.sm : Spacing.md,
          vertical: compact ? Spacing.xs : Spacing.sm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          hoverColor: Colors.grey.withValues(alpha: .04),
          onTap: onTap,
          child: ListTile(
            leading: Icon(
              Icons.warning_amber_outlined,
              size: compact ? 20 : 24,
              color: Colors.grey,
            ),
            title: Text(
              b.jenisBencana,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: compact ? 4 : Spacing.xs),

                // 🔥 SEVERITY PALING ATAS (KONSISTEN)
                _severityBadge(
                  context,
                  b.tingkatKeparahan,
                ),

                const SizedBox(height: 6),

                // lokasi + tanggal
                Text(
                  '${b.lokasi} • ${b.tanggal}',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),

            // ===== TRAILING =====
            trailing: compact
                ? const Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: Colors.grey,
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        tooltip: 'Edit',
                        onPressed: onEdit,
                      ),
                      const Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: Colors.grey,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _severityBadge(BuildContext context, String level) {
    Color textColor;
    Color bgColor;

    switch (level) {
      case 'Berat':
        textColor = AppColors.berat;
        bgColor = AppColors.beratBg;
        break;
      case 'Sedang':
        textColor = AppColors.sedang;
        bgColor = AppColors.sedangBg;
        break;
      default:
        textColor = AppColors.ringan;
        bgColor = AppColors.ringanBg;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.sm,
        vertical: Spacing.xs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        level,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
