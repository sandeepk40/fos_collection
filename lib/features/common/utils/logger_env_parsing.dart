import "package:fos_logger/logger.dart";

LoggerEnvironment parseEnv(String appEnv) {
  if (appEnv == "dev") return LoggerEnvironment.dev;
  if (appEnv == "qa") return LoggerEnvironment.qa;
  if (appEnv == "uat") return LoggerEnvironment.uat;
  if (appEnv == "prod") return LoggerEnvironment.prod;
  if (appEnv == "preprod") return LoggerEnvironment.preprod;
  return LoggerEnvironment.none;
}
