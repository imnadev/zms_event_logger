import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String format(String s) => DateFormat(s).format(this);
}
