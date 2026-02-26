import 'package:intl/intl.dart';

class AppDateFormat {
  static const int UTC = 1;

  static DateFormat formatResult =new  DateFormat("dd/MM/yyyy HH:mm");

  static String convertStringToString(
      {required int type, required String value}) {
    String result = "";
    DateFormat formatUTC = new DateFormat("yyyy-MM-dd'T'HH:mm:ss");
    if (value != "") {
      if (type == UTC) {
        DateTime dateTime = formatUTC.parse(value);
        return formatResult.format(dateTime);
      }
    }
    return result;
  }
}
