import "package:logger/logger.dart";
import "dart:developer" as developer;

void log(
    {required FOSLogLevel level,
    required String module,
    required String message,
    Error? error}) {
  developer.log(message, name: module);
}
