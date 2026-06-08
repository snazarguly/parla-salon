import 'package:intl/intl.dart';

class ParlaDateUtils {
  ParlaDateUtils._();

  static const List<String> turkmenMonths = [
    'Ýanwar', 'Fewral', 'Mart', 'Aprel', 'Maý', 'Iýun',
    'Iýul', 'Awgust', 'Sentýabr', 'Oktýabr', 'Noýabr', 'Dekabr'
  ];

  static const List<String> turkmenWeekdays = [
    'Duşenbe', 'Sişenbe', 'Çarşenbe', 'Penşenbe', 'Anna', 'Şenbe', 'Ýekşenbe'
  ];

  static const List<String> turkmenWeekdaysShort = [
    'Du', 'Si', 'Ça', 'Pe', 'An', 'Şe', 'Ýe'
  ];

  /// Formats date as e.g., "23 Maý 2026"
  static String formatTurkmenDate(DateTime date) {
    final day = date.day;
    final month = turkmenMonths[date.month - 1];
    final year = date.year;
    return '$day $month $year';
  }

  /// Formats date with weekday, e.g. "Şenbe, 23 Maý"
  static String formatTurkmenDateWithWeekday(DateTime date) {
    final weekday = turkmenWeekdays[date.weekday - 1];
    final day = date.day;
    final month = turkmenMonths[date.month - 1];
    return '$weekday, $day $month';
  }

  /// Formats time as "HH:MM"
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  /// Formats duration to e.g. "50 min" or "1 sag 30 min"
  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours sag';
      }
      return '$hours sag $remainingMinutes min';
    }
  }
}
