import 'package:intl/intl.dart';

final _priceFormat = NumberFormat.currency(
  locale: 'tr_TR',
  symbol: r'$',
  decimalDigits: 2,
);
final _discountFormat = NumberFormat('0.##', 'tr_TR');

String cartPrice(double value) => _priceFormat.format(value);
String cartDiscount(double value) => '%${_discountFormat.format(value)}';
