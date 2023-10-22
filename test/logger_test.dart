import "package:flutter/material.dart";
import "package:flutter_logs/flutter_logs.dart";
import "package:flutter_test/flutter_test.dart";
import "package:logger/logger.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";

import "logger_test.mocks.dart";

@GenerateMocks([LoggerImpl, FlutterLogs])
void main() {
  setUp(() {
    WidgetsFlutterBinding.ensureInitialized();
  });

  test("test setup mock which disables the log", () {
    Logger.setLoggerMock();
    expect(Logger.logEnabled, false);
  });

  test("Test logger initialised with setup logger", () {
    MockLoggerImpl mockLoggerImpl = MockLoggerImpl();
    Logger.setUpLogs(environment: LoggerEnvironment.dev, impl: mockLoggerImpl);
    verify(mockLoggerImpl.setUpLogger()).called(1);
  });

  test("Test logger initialised with environment logger", () {
    MockLoggerImpl mockLoggerImpl = MockLoggerImpl();
    Logger.logEnabled = true;
    Logger.setUpLogs(environment: LoggerEnvironment.dev, impl: mockLoggerImpl);
    expect(Logger.environment, LoggerEnvironment.dev);
  });

  test("Test setup log file name", () {
    LoggerImpl loggerImpl = LoggerImpl();
    String fileName = loggerImpl.loggerFileName();
    expect(fileName.isNotEmpty, true);
  });

  test("Test log method called from app uat", () {
    LoggerImpl loggerImpl = LoggerImpl();
    loggerImpl.log(
        level: FOSLogLevel.debug,
        module: "test",
        message: "message",
        environment: LoggerEnvironment.uat);
  });

  // test("Test log method called from app info", () {
  //   LoggerImpl loggerImpl = LoggerImpl();
  //   loggerImpl.log(
  //       level: FOSLogLevel.info,
  //       module: "test",
  //       message: "message",
  //       environment: LoggerEnvironment.dev);
  // });
  //
  // test("Test log method called from app warning", () {
  //   LoggerImpl loggerImpl = LoggerImpl();
  //   loggerImpl.log(
  //       level: FOSLogLevel.warning,
  //       module: "test",
  //       message: "message",
  //       environment: LoggerEnvironment.uat);
  // });
  //
  // test("Test log method called from app error", () {
  //   LoggerImpl loggerImpl = LoggerImpl();
  //   loggerImpl.log(
  //       level: FOSLogLevel.error,
  //       module: "test",
  //       message: "message",
  //       environment: LoggerEnvironment.uat);
  // });

  test("Test log method called from app severe", () {
    LoggerImpl loggerImpl = LoggerImpl();
    loggerImpl.log(
        level: FOSLogLevel.severe,
        module: "test",
        message: "message",
        environment: LoggerEnvironment.dev);
  });
}
