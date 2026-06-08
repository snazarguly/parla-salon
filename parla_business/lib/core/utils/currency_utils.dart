import 'package:intl/intl.dart';

class CurrencyUtils {
  CurrencyUtils._();

  /// Formats value as a currency in Turkmen Manat (e.g., ₸40.00 or 40.00 TMT)
  static String formatManat(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '₸',
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }

  /// Plain string formatter with TMT e.g. "40.00 TMT"
  static String formatPlainTmt(double amount) {
    return '${amount.toStringAsFixed(2)} TMT';
  }
}
