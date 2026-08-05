import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class PrintsManager {
  static final Logger logger = Logger(
    filter: DevelopmentFilter(),
    printer: PrettyPrinter(),
  );
  static void printTrace(String trace) {
    if (kDebugMode) logger.t('Trace: $trace');
  }

  static void printDebug(String debug) {
    if (kDebugMode) logger.d('Debug: $debug');
  }

  static void printInfo(String info) {
    if (kDebugMode) logger.i('Info: $info');
  }

  static void printWarning(String warning) {
    if (kDebugMode) logger.w('Warning: $warning');
  }

  static void printError(String error) {
    if (kDebugMode) logger.e('Error: $error');
  }
}
