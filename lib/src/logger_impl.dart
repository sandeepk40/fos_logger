import "package:flutter/cupertino.dart";
import "package:flutter_logs/flutter_logs.dart";

import "logger_enums.dart";

class Logger {
  static bool logEnabled = true;
  static late LoggerEnvironment _environment;
  static late LoggerImpl _impl;

  static Future<void> setUpLogs(
      {required LoggerEnvironment environment,
      required LoggerImpl impl}) async {
    _impl = impl;
    _environment = environment;
    _impl.setUpLogger();
  }

  static void log(
      {required FOSLogLevel level,
      required String module,
      required String message,
      Error? error}) {
    if (logEnabled) {
      _impl.log(
          level: level,
          module: module,
          message: message,
          error: error,
          environment: _environment);
    }
  }

  @visibleForTesting
  static void setLoggerMock() {
    logEnabled = false;
  }

  @visibleForTesting
  static LoggerEnvironment get environment => Logger._environment;
}

class LoggerImpl {
  Future<void> setUpLogger() async {
    await FlutterLogs.initLogs(
        logLevelsEnabled: [
          LogLevel.INFO,
          LogLevel.WARNING,
          LogLevel.ERROR,
          LogLevel.SEVERE
        ],
        timeStampFormat: TimeStampFormat.TIME_FORMAT_24_FULL,
        directoryStructure: DirectoryStructure.SINGLE_FILE_FOR_DAY,
        logTypesEnabled: [_loggerFileName()],
        logFileExtension: LogFileExtension.LOG,
        logsWriteDirectoryName: "FOSLogs",
        logsExportDirectoryName: "FOSLogs/Exported",
        debugFileOperations: false);
  }

  void log(
      {required FOSLogLevel level,
      required String module,
      required String message,
      Error? error,
      required LoggerEnvironment environment}) {
    switch (level) {
      case FOSLogLevel.debug:
        if (environment == LoggerEnvironment.dev ||
            environment == LoggerEnvironment.qa) {
          FlutterLogs.logInfo("FOS", module, message);
        }
        break;
      case FOSLogLevel.info:
        FlutterLogs.logInfo("FOS", module, message);
        break;
      case FOSLogLevel.warning:
        FlutterLogs.logWarn("FOS", module, message);
        break;
      case FOSLogLevel.error:
        FlutterLogs.logError("FOS", module, message);
        break;
      case FOSLogLevel.severe:
        FlutterLogs.logErrorTrace("FOS", module, message, error ?? Error());
        break;
    }
  }

  String _loggerFileName() {
    DateTime today = DateTime.now();
    String dateSlug =
        "${today.year.toString()}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}-${today.hour.toString()}-${today.minute.toString()}-${today.second.toString()}";
    return dateSlug;
  }

  @visibleForTesting
  String loggerFileName() {
    return _loggerFileName();
  }
}
