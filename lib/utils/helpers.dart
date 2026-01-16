import 'package:flutter/foundation.dart';

/// Retry helper for network operations with exponential backoff
class RetryHelper {
  /// Retry an async operation with configurable attempts and delay
  static Future<T> retry<T>(
    Future<T> Function() operation, {
    int maxAttempts = 3,
    Duration initialDelay = const Duration(seconds: 1),
    bool exponentialBackoff = true,
  }) async {
    int attempts = 0;
    Duration delay = initialDelay;

    while (true) {
      try {
        attempts++;
        return await operation();
      } catch (e) {
        if (attempts >= maxAttempts) {
          debugPrint('[RetryHelper] All $maxAttempts attempts failed: $e');
          rethrow;
        }
        
        debugPrint('[RetryHelper] Attempt $attempts failed, retrying in ${delay.inMilliseconds}ms...');
        await Future.delayed(delay);
        
        if (exponentialBackoff) {
          delay *= 2;
        }
      }
    }
  }

  /// Retry with a timeout per attempt
  static Future<T> retryWithTimeout<T>(
    Future<T> Function() operation, {
    int maxAttempts = 3,
    Duration timeout = const Duration(seconds: 10),
    Duration delayBetweenAttempts = const Duration(seconds: 1),
  }) async {
    int attempts = 0;

    while (true) {
      try {
        attempts++;
        return await operation().timeout(timeout);
      } catch (e) {
        if (attempts >= maxAttempts) {
          debugPrint('[RetryHelper] All $maxAttempts attempts failed: $e');
          rethrow;
        }
        
        debugPrint('[RetryHelper] Attempt $attempts failed, retrying...');
        await Future.delayed(delayBetweenAttempts);
      }
    }
  }
}

/// App-wide logger utility
class AppLogger {
  static bool _enabled = kDebugMode;

  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  static void log(String message, {String? tag}) {
    if (_enabled) {
      final prefix = tag != null ? '[$tag]' : '[CarHouse]';
      debugPrint('$prefix $message');
    }
  }

  static void info(String message, {String? tag}) {
    log('ℹ️ $message', tag: tag);
  }

  static void success(String message, {String? tag}) {
    log('✅ $message', tag: tag);
  }

  static void warning(String message, {String? tag}) {
    log('⚠️ $message', tag: tag);
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (_enabled) {
      debugPrint('[CarHouse ERROR] ❌ $message');
      if (error != null) {
        debugPrint('  Error: $error');
      }
      if (stackTrace != null) {
        debugPrint('  StackTrace: $stackTrace');
      }
    }
    // In production, you could send this to a crash reporting service
  }
}
