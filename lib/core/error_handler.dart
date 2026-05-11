import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_logger.dart';

class AppError {
  final String message;
  final String? code;
  final dynamic originalError;

  AppError(this.message, {this.code, this.originalError});

  @override
  String toString() => message;
}

class ErrorHandler {
  static AppError handleError(dynamic error, [StackTrace? stackTrace]) {
    AppLogger.e('Handled error', error, stackTrace);

    if (error is AuthException) {
      return AppError(error.message, code: error.statusCode, originalError: error);
    }

    if (error is PostgrestException) {
      String msg = 'A database error occurred.';
      if (error.code == '23505') {
        msg = 'This record already exists.';
      } else if (error.code == '42501') {
        msg = 'You do not have permission to perform this action.';
      }
      return AppError(msg, code: error.code, originalError: error);
    }

    if (error is StorageException) {
      return AppError(error.message, code: error.statusCode, originalError: error);
    }

    // Network or Timeout issues
    final errStr = error.toString().toLowerCase();
    if (errStr.contains('socket') || errStr.contains('network') || errStr.contains('offline')) {
      return AppError('No internet connection. Please check your network.', code: 'network', originalError: error);
    }
    if (errStr.contains('timeout')) {
      return AppError('The request timed out. Please try again.', code: 'timeout', originalError: error);
    }

    return AppError('An unexpected error occurred. Please try again.', originalError: error);
  }

  static void showSnackBar(BuildContext context, dynamic error) {
    final appError = handleError(error);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(appError.message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'DISMISS',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }
}
