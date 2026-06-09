import 'package:intl/intl.dart';

/// Shared formatting helpers (currency, etc.).
abstract final class Formatters {
  Formatters._();

  static final NumberFormat _lak = NumberFormat.decimalPattern('en_US');

  /// Formats a LAK amount with thousands separators, e.g. `15500000` →
  /// `"15,500,000 ກີບ"`.
  static String currency(num value, {bool withUnit = true}) {
    final formatted = _lak.format(value);
    return withUnit ? '$formatted ກີບ' : formatted;
  }
}
