import 'package:intl/intl.dart';

String formateHuman(int i) {
  return NumberFormat.compactCurrency(decimalDigits: 0, symbol: '').format(i);
}
