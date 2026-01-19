import 'package:flutter/material.dart';
import 'package:sibena_web/core/theme/spacing.dart';
import 'package:sibena_web/features/dashboard/models/dashboard_summary_models.dart';
import 'package:sibena_web/features/dashboard/widgets/kpi_card.dart';

class DashboardKpiSection extends StatelessWidget {
  final DashboardSummaryModel summary;

  const DashboardKpiSection({
    super.key,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: Spacing.md,
      runSpacing: Spacing.md,
      children: [
        KpiCard(
          title: 'Bencana Aktif',
          value: summary.activeDisasters.toString(),
          icon: Icons.warning_amber_outlined,
        ),
        KpiCard(
          title: 'Lokasi Terdampak',
          value: summary.affectedLocations.toString(),
          icon: Icons.map_outlined,
        ),
        KpiCard(
          title: 'Terparah',
          value: summary.worstDisaster?.jenisBencana ?? '-',
          icon: Icons.flash_on_outlined,
        ),
      ],
    );
  }
}
