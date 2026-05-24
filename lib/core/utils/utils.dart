import 'package:crypto/crypto.dart';

class PasswordUtil {
  static String hashPassword(String password) {
    return sha256.convert(password.codeUnits).toString();
  }

  static bool verifyPassword(String password, String hash) {
    return hashPassword(password) == hash;
  }
}

class ValidationUtil {
  static bool isValidEmail(String email) {
    final normalizedEmail = email.trim();
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(normalizedEmail);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static bool isValidUsername(String username) {
    return username.isNotEmpty && username.length >= 3;
  }
}

class DateTimeUtil {
  static String getCurrentIso8601() {
    return DateTime.now().toIso8601String();
  }

  static String formatDate(String iso8601) {
    try {
      final date = DateTime.parse(iso8601);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return iso8601;
    }
  }

  static String formatDateTime(String iso8601) {
    try {
      final date = DateTime.parse(iso8601);
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return iso8601;
    }
  }

  static int daysSince(String iso8601) {
    try {
      final date = DateTime.parse(iso8601);
      return DateTime.now().difference(date).inDays;
    } catch (e) {
      return 0;
    }
  }
}

class NumberUtil {
  static String formatNumber(int number) {
    return number.toString().padLeft(2, '0');
  }

  static String formatPercentage(double value) {
    return '${(value * 100).toStringAsFixed(1)}%';
  }

  static double calculatePercentage(int completed, int total) {
    if (total == 0) return 0;
    return completed / total;
  }
}
