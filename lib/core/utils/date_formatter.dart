import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String format(DateTime? date) {
    if (date == null) return '--';
    return DateFormat('MMMM d, yyyy').format(date);
  }

  static String shortDate(DateTime? date) {
    if (date == null) return '--';
    return DateFormat('MMM d, yyyy').format(date);
  }

  static String isoDate(DateTime? date) {
    if (date == null) return '--';
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String timeOnly(DateTime? time) {
    if (time == null) return '--';
    return DateFormat('HH:mm').format(time);
  }

  static String dateTime(DateTime? dateTime) {
    if (dateTime == null) return '--';
    return DateFormat('MMMM d, yyyy HH:mm').format(dateTime);
  }
}
