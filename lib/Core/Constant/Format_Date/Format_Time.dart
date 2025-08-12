class FormatTime {
  static String formatToHMS(String rawDate) {
    try {
      final date = DateTime.parse(rawDate);
      String twoDigits(int n) => n.toString().padLeft(2, '0');

      final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
      final period = date.hour >= 12 ? "PM" : "AM";

      return "${twoDigits(hour)}:${twoDigits(date.minute)}:${twoDigits(date.second)} $period";
    } catch (e) {
      return rawDate;
    }
  }
}