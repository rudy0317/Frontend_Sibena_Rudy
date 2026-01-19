import 'package:flutter/material.dart';
import 'package:sibena_web/core/utils/date_formatter.dart';
import 'package:sibena_web/features/dashboard/models/dashboard_summary_models.dart';
import 'package:sibena_web/features/dashboard/services/dashboard_service.dart';
import 'package:sibena_web/features/dashboard/widgets/kpi_card.dart';
import 'package:sibena_web/features/dashboard/widgets/recent_bencana_list.dart';
import 'package:sibena_web/features/bencana/pages/bencana_list_page.dart';
import 'package:sibena_web/features/dashboard/widgets/dashboard_header.dart';
import 'package:sibena_web/core/theme/spacing.dart';
import 'package:sibena_web/features/dashboard/widgets/static_map_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<DashboardSummaryModel> _future;

  @override
  void initState() {
    super.initState();
    _future = DashboardService.fetchSummary();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () {
              setState(() {
                _future = DashboardService.fetchSummary();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<DashboardSummaryModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat dashboard'));
          }

          final data = snapshot.data!;
          final worst = data.worstDisaster;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const DashboardHeader(),
                      const SizedBox(height: Spacing.lg),

                      Text(
                        'Per hari ini terdapat ${data.activeDisasters} bencana aktif yang masih berlangsung di berbagai wilayah.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                      ),

                      const SizedBox(height: Spacing.md),

                      /// ===== KPI =====
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          KpiCard(
                            title: 'Bencana Aktif',
                            value: data.activeDisasters.toString(),
                            subtitle:
                                'Masih berlangsung dan belum dinyatakan selesai',
                            icon: Icons.warning_amber_outlined,
                          ),
                          KpiCard(
                            title: 'Lokasi Terdampak',
                            value: data.affectedLocations.toString(),
                            subtitle: 'Wilayah yang terdampak langsung',
                            icon: Icons.map_outlined,
                          ),
                          KpiCard(
                            title: 'Terparah Saat Ini',
                            value: worst != null
                                ? '${worst.jenisBencana} – ${worst.lokasi}'
                                : '-',
                            subtitle:
                                'Berdasarkan tingkat keparahan tertinggi',
                            icon: Icons.flash_on_outlined,
                          ),
                        ],
                      ),

                      const SizedBox(height: Spacing.lg),

                      /// ===== STATIC MAP =====
                      const StaticMapCard(),

                      const SizedBox(height: Spacing.lg),

                      /// ===== RECENT HEADER =====
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Bencana Terbaru',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Daftar bencana yang baru ditambahkan atau diperbarui.',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall,
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const BencanaListPage(),
                                ),
                              );
                            },
                            child: const Text('Lihat Semua'),
                          ),
                        ],
                      ),

                      const SizedBox(height: Spacing.sm),

                      /// ===== RECENT LIST =====
                      RecentBencanaList(),

                      const SizedBox(height: Spacing.md),

                      /// ===== LAST UPDATE =====
                      Text(
                        'Update terakhir: ${DateFormatter.human(data.lastUpdate)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
