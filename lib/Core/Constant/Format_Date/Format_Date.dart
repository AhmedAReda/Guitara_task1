class FormatDate {
  static String formatToDMY(String rawDate) {
    try {
      final date = DateTime.parse(rawDate);
      return "${date.day}/${date.month}/${date.year}";
    } catch (e) {
      return rawDate;
    }
  }
}
