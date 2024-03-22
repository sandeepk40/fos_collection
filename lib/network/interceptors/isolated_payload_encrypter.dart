import "dart:convert";
import "dart:math";
import "dart:typed_data";

import "package:basic_utils/basic_utils.dart";
import "package:convert/convert.dart";
import "package:crypto/crypto.dart" as crypto;
import "package:encrypt/encrypt.dart" as encrypt;
import "package:encrypt/encrypt.dart";
import "package:flutter/material.dart";
import "package:logger/logger.dart";
import "package:pointycastle/asymmetric/pkcs1.dart";
import "package:pointycastle/asymmetric/rsa.dart";

import "../utils/isolated_convert_to_string.dart";
import "../isolated_logger.dart" as logger;

class IsolatedPayloadEncrypter {
  late RSAPublicKey _rsaKey;
  late String _aesKey;
  late String _nonce;
  late IV _iv;

  IsolatedPayloadEncrypter({required String rsaKey}) {
    _rsaKey = _getPublicKeyFromBase64EncodedKey(rsaKey);
    _aesKey = _generateAESKey();
    _nonce = _getRandomString();
    _iv = _generateIV(_nonce);
  }

  String encryptedPayload({required Map<dynamic, dynamic> payload}) {
    return "$_hexNonce.${_encryptPayload(payload: payload)}";
  }

  String get _hexNonce {
    return hex.encode(_nonce.codeUnits);
  }

  String get unencryptedAESKey {
    return _aesKey;
  }

  String get encryptedAESKey {
    final encryptor = PKCS1Encoding(RSAEngine())
      ..init(true, PublicKeyParameter<RSAPublicKey>(_rsaKey));

    final Uint8List res =
        _processInBlocks(encryptor, Uint8List.fromList(_aesKey.codeUnits));
    final base64Str = base64Encode(res);
    return base64Str;
  }

  String _encryptPayload({required Map<dynamic, dynamic> payload}) {
    final crypto.Digest aesDigest = crypto.sha256.convert(utf8.encode(_aesKey));
    final res = convertAesToString(aesDigest.bytes as Uint8List);
    String newAesKey = "";
    for (int i = 0; i < 32; i++) {
      newAesKey = newAesKey + res[i];
    }

    encrypt.Key key = encrypt.Key.fromUtf8(newAesKey);
    final encrypter = encrypt.Encrypter(AES(key, mode: AESMode.cbc));
    String jsonString = json.encode(payload);
    final encrypted = encrypter.encrypt(jsonString, iv: _iv);
    logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message:
            "Payload size after encryption: ${encrypted.base64.length / (1024 * 1024)} mb");
    return encrypted.base64;
  }

  IV _generateIV(String nonce) {
    final base64EncodedStr = base64Encode(nonce.codeUnits);
    return IV.fromBase64(base64EncodedStr);
  }

  String _getRandomString({int length = 16}) {
    Random rnd = Random();
    const chars =
        "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890";
    return String.fromCharCodes(Iterable.generate(
        length, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
  }

  String _generateAESKey({int length = 16}) {
    final Random generator = Random.secure();
    final Uint8List bytes = Uint8List.fromList(
        List.generate(length, (index) => generator.nextInt(256)));
    String hexString =
        bytes.map((e) => e.toRadixString(length).padLeft(2, "0")).join();
    return hexString;
  }

  RSAPublicKey _getPublicKeyFromBase64EncodedKey(String b64) {
    final pem =
        "-----BEGIN RSA PUBLIC KEY-----\n$b64\n-----END RSA PUBLIC KEY-----";
    return CryptoUtils.rsaPublicKeyFromPem(pem);
  }

  Uint8List _processInBlocks(AsymmetricBlockCipher engine, Uint8List input) {
    final numBlocks = input.length ~/ engine.inputBlockSize +
        ((input.length % engine.inputBlockSize != 0) ? 1 : 0);

    final output = Uint8List(numBlocks * engine.outputBlockSize);

    var inputOffset = 0;
    var outputOffset = 0;
    while (inputOffset < input.length) {
      final chunkSize = (inputOffset + engine.inputBlockSize <= input.length)
          ? engine.inputBlockSize
          : input.length - inputOffset;

      outputOffset += engine.processBlock(
          input, inputOffset, chunkSize, output, outputOffset);

      inputOffset += chunkSize;
    }

    return (output.length == outputOffset)
        ? output
        : output.sublist(0, outputOffset);
  }

  @visibleForTesting
  String generateAESKey({int length = 16}) {
    return _generateAESKey(length: length);
  }

  @visibleForTesting
  String generateNonceForTesting({int length = 16}) {
    return _getRandomString(length: length);
  }

  @visibleForTesting
  String get hexNonceForTesting {
    return _hexNonce;
  }

  @visibleForTesting
  RSAPublicKey get rsaKeyForTesting {
    return _rsaKey;
  }

  @visibleForTesting
  IV generateIVForTesting(String nonce) {
    return _generateIV(nonce);
  }

  @visibleForTesting
  IV get ivForTesting {
    return _iv;
  }

  @visibleForTesting
  String encryptPayloadMapForTesting({required Map<dynamic, dynamic> payload}) {
    return _encryptPayload(payload: payload);
  }
}
