import "dart:ffi";

import "package:json_annotation/json_annotation.dart";
part "isolated_network_config_model.g.dart";

@JsonSerializable()
class IsolatedNetworkConfigModel {
  late String? userId;
  late String collectionBaseUrl;
  late String rsaKey;
  late bool isEncryptionEnabled;
  late int connectTimeOut;
  late int receiveTimeOut;
  late String? accessToken;
  late String? accessTokenExpiry;
  late int databaseVersion;

  IsolatedNetworkConfigModel({
    required this.userId,
    required this.collectionBaseUrl,
    required this.rsaKey,
    required this.isEncryptionEnabled,
    required this.connectTimeOut,
    required this.receiveTimeOut,
    required this.accessToken,
    required this.accessTokenExpiry,
    required this.databaseVersion,
  });

  factory IsolatedNetworkConfigModel.fromJson(
      Map<String, dynamic> json) =>
      _$IsolatedNetworkConfigModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$IsolatedNetworkConfigModelToJson(this);
}