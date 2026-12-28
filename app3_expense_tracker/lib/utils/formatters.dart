import 'package:intl/intl.dart';

final _naira = NumberFormat.currency(symbol: '₦', decimalDigits: 2);
final _date = DateFormat('d MMM yyyy');

String formatMoney(int kobo) => _naira.format(kobo / 100);

String formatDate(DateTime date) => _date.format(date);
