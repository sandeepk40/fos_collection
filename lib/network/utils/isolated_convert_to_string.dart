import "dart:typed_data";

import "package:convert/convert.dart";
import "package:logger/logger.dart";

import "../isolated_logger.dart" as logger;

String convertAesToString(Uint8List encodeHash) {
  BigInt number = BigInt.parse(hex.encode(encodeHash), radix: 16);

  String hexString = number.toRadixString(16);
  logger.log(
      level: FOSLogLevel.info,
      module: "Payload Encryption / Decryption",
      message: "Hex String: $hexString");
  return hexString;
}
