import 'package:intl/intl.dart';

class DateTimeHelper {
  static String changeDateFormatAllocatedAccount(String inputDate) {
    final inputFormat = DateFormat("ddMMyyyy");
    final outputFormat = DateFormat("dd MMM yyyy");
    final parsedDate = inputFormat.parse(inputDate);
    final formattedDate = outputFormat.format(parsedDate);
    return formattedDate;
  }
}
