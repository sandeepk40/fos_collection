// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isolated_network_config_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IsolatedNetworkConfigModel _$IsolatedNetworkConfigModelFromJson(
        Map<String, dynamic> json) =>
    IsolatedNetworkConfigModel(
      userId: json['userId'] as String?,
      collectionBaseUrl: json['collectionBaseUrl'] as String,
      rsaKey: json['rsaKey'] as String,
      isEncryptionEnabled: json['isEncryptionEnabled'] as bool,
      connectTimeOut: json['connectTimeOut'] as int,
      receiveTimeOut: json['receiveTimeOut'] as int,
      accessToken: json['accessToken'] as String?,
      accessTokenExpiry: json['accessTokenExpiry'] as String?,
      databaseVersion: json['databaseVersion'] as int,
    );

Map<String, dynamic> _$IsolatedNetworkConfigModelToJson(
        IsolatedNetworkConfigModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'collectionBaseUrl': instance.collectionBaseUrl,
      'rsaKey': instance.rsaKey,
      'isEncryptionEnabled': instance.isEncryptionEnabled,
      'connectTimeOut': instance.connectTimeOut,
      'receiveTimeOut': instance.receiveTimeOut,
      'accessToken': instance.accessToken,
      'accessTokenExpiry': instance.accessTokenExpiry,
      'databaseVersion': instance.databaseVersion,
    };
