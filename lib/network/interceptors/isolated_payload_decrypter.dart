import "dart:convert";
import "dart:isolate";
import "dart:typed_data";

import "package:convert/convert.dart";
import "package:crypto/crypto.dart" as crypto;
import "package:encrypt/encrypt.dart";
import "package:flutter/cupertino.dart" as cupertino;
import "package:logger/logger.dart";

import "../utils/isolated_convert_to_string.dart";
import "../isolated_logger.dart" as logger;

class IsolatedPayloadDecrypter {
  late String _aesKey;

  IsolatedPayloadDecrypter({required String aesKey}) {
    _aesKey = aesKey;
  }

  Map<dynamic, dynamic>? decryptPayload(
      {required String payload,
      Function(Map<dynamic, dynamic>)? completion,
      bool isAsync = false}) {
    logger.log(
        level: FOSLogLevel.info,
        module: "Payload Decryption",
        message:
            "####### Payload Decryption Started, Aes: $_aesKey ##########");

    final crypto.Digest aesDigest = crypto.sha256.convert(utf8.encode(_aesKey));
    final res = convertAesToString(aesDigest.bytes as Uint8List);

    String newAesKey = "";
    for (int i = 0; i < 32; i++) {
      newAesKey = newAesKey + res[i];
    }

    final decrypter = Encrypter(
      AES(Key.fromUtf8(newAesKey), mode: AESMode.cbc),
    );
    final nonce = payload.split(".")[0];
    final encryptedData = payload.split(".")[1];
    final nonceBytes = hex.decode(nonce);
    final iv = IV(nonceBytes as Uint8List);
    Encrypted encrypted = Encrypted.fromBase64(encryptedData);

    if (isAsync) {
      _decryptUsingIsolate(encrypted, iv, decrypter, (decrypted) {
        if (decrypted == "::ERROR::") {
          cupertino.debugPrint("payload decrypt error from library");
          completion?.call({});
        } else {
          completion?.call(json.decode(decrypted));
        }
      });

      return null;
    } else {
      final decrypted = decrypter.decrypt(encrypted, iv: iv);

      return json.decode(decrypted);
    }
  }

  // Reason for isolate: https://github.com/leocavalcante/encrypt/issues/64
  // `decrypter.decrypt(encrypted, iv: iv)` block main thread -> Issue is evident when downloading document.
  Future<void> _decryptUsingIsolate(Encrypted encrypted, IV iv,
      Encrypter decrypter, Function(String) completion) async {
    final receivePort = ReceivePort();

    final isolate = await Isolate.spawn(
      _decrypt,
      [encrypted, iv, decrypter, receivePort.sendPort],
    );

    receivePort.listen((message) {
      receivePort.close();
      isolate.kill();
      completion(message);
    });
  }

  void _decrypt(List<Object> arguments) {
    Encrypted encrypted = arguments[0] as Encrypted;
    IV iv = arguments[1] as IV;
    Encrypter decrypter = arguments[2] as Encrypter;
    SendPort sendPort = arguments[3] as SendPort;

    try {
      final decrypted = decrypter.decrypt(encrypted, iv: iv);
      sendPort.send(decrypted);
    } catch (e) {
      sendPort.send("::ERROR::");
    }
  }
}
