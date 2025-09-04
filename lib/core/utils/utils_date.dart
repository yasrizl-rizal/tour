import 'package:intl/intl.dart';

class UtilsDate {
  dateToHumanable(DateTime datetime) {
    final DateFormat customFormatter = DateFormat('dd MMMM yyyy');
    final String customFormatted = customFormatter.format(datetime);
    return customFormatted;
  }
}
