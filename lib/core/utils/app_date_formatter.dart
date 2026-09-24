

import 'package:intl/intl.dart';

class AppDateFormatter {
  static DateTime stringToDateTimeMMMdy (String date){
    return DateFormat('MMM d, y').parse(date);
  }
  static String dateToString(DateTime dateTime, [String? locale]) {
    return DateFormat('dd MMM yyyy', locale).format(dateTime);
  }
  static String dateToStringMMDY(DateTime dateTime, [String? locale]) {

    return DateFormat('MMM d, y').format(dateTime);
  }
  static String dateToStringDay(DateTime dateTime, [String? locale]) {
    return DateFormat('EEEE, d MMM yyyy', locale).format(dateTime);
  }
  static String dateToStringDayAndTime(DateTime dateTime, [String? locale]) {
    return DateFormat('E,d-MMM-yyyy HH:mm', locale).format(dateTime);
  }

  static String dateToStringDateAndTime(DateTime dateTime, [String? locale]) {
    return DateFormat('yyyy-MM-dd HH:mm a', locale).format(dateTime);
  }

  static String dateToStringToServer(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  static String dateToStringHHMMA(DateTime dateTime,[String? locale]) {
    return DateFormat('hh:mm a',locale).format(dateTime.toLocal());
  }
  // String inputString = "05/20/2023 09:44 PM";
  // DateTime dateTime = DateFormat("MM/dd/yyyy hh:mm a").parse(inputString);
  // String formattedTime = DateFormat("hh:mm a").format(dateTime);
  //
  // print(formattedTime);  // Output: 09:44 PM
  static DateTime stringToDateTime (String date){
    try {
      return DateTime.parse(date);
    } catch (_) {
      DateTime dateTime = DateFormat("MM/dd/yyyy").parse(date);
      String formattedDate = DateFormat("yyyy-MM-ddTHH:mm:ss").format(dateTime);
       return DateTime.parse(formattedDate);

    }
  }
  String getArabicDate() {
    final now = DateTime.now();

    final dayName = DateFormat('EEEE', 'ar').format(now);
    final date = DateFormat('d MMMM', 'ar').format(now);

    return "$dayName , $date";
  }
  String getMonthYearArabic() {
    final now = DateTime.now();

    return DateFormat('MMMM yyyy', 'ar').format(now);
  }
  static DateTime stringToDateTimeISO8601(String date) {
    try {
      DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss.SSS").parse(date);
      DateTime dateTimeT = DateFormat('MMM d, y').parse(dateTime.toString());
      return dateTimeT;
    } catch (_) {
      try {
        DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse(date);
        DateTime dateTimeT = DateFormat('MMM d, y').parse(dateTime.toString());
        return dateTimeT;
      } catch (_) {
        DateTime dateTime = DateFormat('yyyy-MM-ddTHH:mm:ss').parse(date);
        DateTime dateTimeT = DateFormat('MMM d, y').parse(dateTime.toString());
        return dateTimeT;

      }

    }
  }
  static String convertStringToString(String dateTimeString) {
    // Original string
    // String dateTimeString = "2024-09-17T14:16:20.2795698";

    // Parse the string into a DateTime object
    DateTime dateTime = DateTime.parse(dateTimeString);

    // Format the DateTime to get only the date part
    String formattedDate = "${dateTime.year.toString().padLeft(4, '0')}-"
        "${dateTime.month.toString().padLeft(2, '0')}-"
        "${dateTime.day.toString().padLeft(2, '0')}";

    return formattedDate;
  }

  // static DateTime stringToDateTimeMMMdy (String date){
  //   return DateFormat('MMM d, y').parse(date);
  // }
  static DateTime stringToDateTimeAnotherFormat (String date){
    return DateFormat("MM/dd/yyyy hh:mm a").parse(date);
  }

  static int differenceBetweenTwoDate(DateTime date1, DateTime date2) {
    return date2.difference(date1).inDays;
  }
}
