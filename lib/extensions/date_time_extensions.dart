import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  /// Returns date in format: dd MMM yyyy (e.g. 01 Jan 2024)
  String get toFormattedDate {
    return DateFormat('dd MMM yyyy').format(this);
  }

  /// Returns date in format: dd/MM/yyyy (e.g. 01/01/2024)
  String get toShortDate {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  /// Returns time in format: hh:mm a (e.g. 10:30 AM)
  String get toFormattedTime {
    return DateFormat('hh:mm a').format(this);
  }

  /// Returns full date and time: dd MMM yyyy, hh:mm a
  String get toFullDateTime {
    return DateFormat('dd MMM yyyy, hh:mm a').format(this);
  }

  /// Returns true if this date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Returns true if this date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  /// Returns a readable time ago string (e.g. "2 hours ago")
  String get timeAgo {
    final duration = DateTime.now().difference(this);
    if (duration.inDays > 8) {
      return toFormattedDate;
    } else if ((duration.inDays / 7).floor() >= 1) {
      return '1 week ago';
    } else if (duration.inDays >= 2) {
      return '${duration.inDays} days ago';
    } else if (duration.inDays >= 1) {
      return 'Yesterday';
    } else if (duration.inHours >= 2) {
      return '${duration.inHours} hours ago';
    } else if (duration.inHours >= 1) {
      return 'An hour ago';
    } else if (duration.inMinutes >= 2) {
      return '${duration.inMinutes} minutes ago';
    } else if (duration.inMinutes >= 1) {
      return 'A minute ago';
    } else if (duration.inSeconds >= 3) {
      return '${duration.inSeconds} seconds ago';
    } else {
      return 'Just now';
    }
  }
}
