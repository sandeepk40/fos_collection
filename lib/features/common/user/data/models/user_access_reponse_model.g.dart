// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_access_reponse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserAccessResponseModel _$UserAccessResponseModelFromJson(
        Map<String, dynamic> json) =>
    UserAccessResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserAccessResponseModelToJson(
        UserAccessResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorMessages': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      userId: json['userId'] as String? ?? '',
      isLmsActive: json['isLmsActive'] as bool? ?? true,
      isFinnoneActive: json['isFinnoneActive'] as bool? ?? true,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'userId': instance.userId,
      'isLmsActive': instance.isLmsActive,
      'isFinnoneActive': instance.isFinnoneActive,
    };
