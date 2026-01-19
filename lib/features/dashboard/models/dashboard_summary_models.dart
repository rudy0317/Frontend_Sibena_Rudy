import 'package:sibena_web/features/bencana/models/bencana_model.dart';

class DashboardSummaryModel {
  final int activeDisasters;
  final int affectedLocations;
  final Bencana? worstDisaster;
  final DateTime lastUpdate;

  DashboardSummaryModel({
    required this.activeDisasters,
    required this.affectedLocations,
    required this.worstDisaster,
    required this.lastUpdate,
  });
}
