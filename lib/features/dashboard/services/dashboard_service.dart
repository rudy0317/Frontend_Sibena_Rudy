import 'package:sibena_web/features/bencana/services/bencana_service.dart';
import 'package:sibena_web/features/dashboard/models/dashboard_summary_models.dart';
import 'package:sibena_web/features/bencana/models/bencana_model.dart';

class DashboardService {
  static Future<DashboardSummaryModel> fetchSummary() async {
    final List<Bencana> list = await BencanaService.fetchBencana();

    final lokasiTerdampak = list
        .map((e) => e.lokasi)
        .toSet()
        .length;

    const Map<String, int> severityRank = {
      'Ringan': 1,
      'Sedang': 2,
      'Berat': 3,
    };

    Bencana? worst;

    if (list.isNotEmpty) {
      final sorted = [...list];

      sorted.sort((a, b) {
        final rankA = severityRank[a.tingkatKeparahan] ?? 0;
        final rankB = severityRank[b.tingkatKeparahan] ?? 0;

        if (rankA != rankB) {
          return rankB.compareTo(rankA);
        }

        final dateA = DateTime.tryParse(a.tanggal);
        final dateB = DateTime.tryParse(b.tanggal);

        if (dateA == null || dateB == null) return 0;
        return dateB.compareTo(dateA);
      });

      worst = sorted.first;
    }

    return DashboardSummaryModel(
      activeDisasters: list.length,
      affectedLocations: lokasiTerdampak,
      worstDisaster: worst,
      lastUpdate: DateTime.now(),
    );
  }
}
