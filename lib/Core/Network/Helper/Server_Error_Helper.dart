class ServerErrorHelper {
  static String getFirstError(Map<String, dynamic>? errors) {
    if (errors == null) return 'حدث خطأ غير متوقع';

    for (var value in errors.values) {
      if (value is List && value.isNotEmpty) {
        return value.first.toString();
      }
    }

    return 'حدث خطأ غير متوقع';
  }

  static String getErrorsByField(Map<String, dynamic>? errors, String key) {
    if (errors == null) return 'حدث خطأ غير متوقع';

    if (!errors.containsKey(key)) {
      return 'لا يوجد خطأ متعلق بـ "$key"';
    }

    final value = errors[key];

    if (value is List && value.isNotEmpty) {
      return value.map((e) => e.toString()).join('\n');
    } else if (value is String) {
      return value;
    }

    return 'لا يوجد خطأ واضح في "$key"';
  }

  static bool hasErrorKey(
      Map<String, dynamic>? errors, String key, String value) {
    if (errors == null || !errors.containsKey(key)) return false;
    final val = errors[key];
    if (val is List) return val.contains(value);
    if (val is String) return val == value;
    return false;
  }
}
