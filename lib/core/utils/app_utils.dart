import 'package:flutter/material.dart';

class AppUtils {
  // Prevent instantiation
  AppUtils._();

  /// Validates email format
  static String? validateEmail(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value!)) {
      return 'Please enter a valid email';
    }
    
    return null;
  }

  /// Validates password strength
  static String? validatePassword(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Password is required';
    }
    
    if (value!.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    return null;
  }

  /// Validates phone number
  static String? validatePhone(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Phone number is required';
    }
    
    // Remove non-numeric characters
    final cleanedPhone = value!.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (cleanedPhone.length < 10) {
      return 'Please enter a valid phone number';
    }
    
    return null;
  }

  /// Formats phone number
  static String formatPhoneNumber(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');
    
    if (cleaned.length == 10) {
      return '${cleaned.substring(0, 3)} ${cleaned.substring(3, 6)} ${cleaned.substring(6)}';
    } else if (cleaned.length == 11) {
      return '+${cleaned.substring(0, 1)} ${cleaned.substring(1, 3)} ${cleaned.substring(3, 6)} ${cleaned.substring(6)}';
    }
    
    return phone;
  }

  /// Masks email for display
  static String maskEmail(String email) {
    if (!email.contains('@')) return email;
    
    final parts = email.split('@');
    final localPart = parts[0];
    final domain = parts[1];
    
    if (localPart.length <= 2) {
      return email;
    }
    
    final masked = localPart[0] + 
                   '*' * (localPart.length - 2) + 
                   localPart[localPart.length - 1];
    
    return '$masked@$domain';
  }

  /// Checks if string contains only numbers
  static bool isNumeric(String? value) {
    if (value == null || value.isEmpty) return false;
    return RegExp(r'^[0-9]+$').hasMatch(value);
  }

  /// Converts duration to readable string
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  /// Formats date to readable string
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  /// Formats datetime to readable string with time
  static String formatDateTime(DateTime dateTime) {
    final date = '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    final time = '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
    return '$date $time';
  }

  /// Calculates time ago from a datetime
  static String timeAgo(DateTime dateTime) {
    final duration = DateTime.now().difference(dateTime);
    
    if (duration.inSeconds < 60) {
      return 'just now';
    } else if (duration.inMinutes < 60) {
      return '${duration.inMinutes}m ago';
    } else if (duration.inHours < 24) {
      return '${duration.inHours}h ago';
    } else if (duration.inDays < 7) {
      return '${duration.inDays}d ago';
    } else if (duration.inDays < 30) {
      return '${(duration.inDays / 7).floor()}w ago';
    } else if (duration.inDays < 365) {
      return '${(duration.inDays / 30).floor()}mo ago';
    } else {
      return '${(duration.inDays / 365).floor()}y ago';
    }
  }

  /// Debounce function for text input
  static Future<void> debounce(
    Future<void> Function() callback, {
    Duration duration = const Duration(milliseconds: 500),
  }) async {
    await Future.delayed(duration);
    await callback();
  }

  /// Hides keyboard
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Shows snackbar
  static void showSnackBar(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 2),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }

  /// Shows success snackbar
  static void showSuccessSnackBar(
    BuildContext context, {
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Shows error snackbar
  static void showErrorSnackBar(
    BuildContext context, {
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Shows loading dialog
  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  /// Closes loading dialog
  static void closeLoadingDialog(BuildContext context) {
    Navigator.pop(context);
  }

  /// Checks if value is null or empty
  static bool isEmpty(dynamic value) {
    if (value == null) return true;
    if (value is String) return value.isEmpty;
    if (value is List) return value.isEmpty;
    if (value is Map) return value.isEmpty;
    return false;
  }

  /// Gets device screen size
  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  /// Checks if device is in landscape
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Gets device padding (safe area)
  static EdgeInsets getDevicePadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Checks internet connectivity status
  /// Note: Requires connectivity_plus package
  static bool hasInternetConnection() {
    // Implementation would check actual connectivity
    return true;
  }

  /// Deep link parser
  static Map<String, String> parseDeepLink(Uri uri) {
    return uri.queryParameters;
  }
}
