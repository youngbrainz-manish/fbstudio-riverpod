import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(DateTime? dateTime) {
    if (dateTime == null) {
      return 'N/A';
    }
    return DateFormat('MMMM d, yyyy ''at'' HH:mm').format(dateTime);
  }
}
