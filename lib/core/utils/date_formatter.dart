import 'package:intl/intl.dart';

class DateFormatter {
  static String human(DateTime date) {
    return DateFormat('dd MMM yyyy • HH:mm', 'id_ID').format(date);
  }

  static String fromIso(String iso) {
    final parsed = DateTime.tryParse(iso);
    if (parsed == null) return '-';
    return human(parsed);
  }
}
