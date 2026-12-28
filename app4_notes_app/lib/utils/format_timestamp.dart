import 'package:intl/intl.dart';

final _format = DateFormat('d MMM yyyy, h:mm a');

String formatTimestamp(DateTime time) => _format.format(time);
