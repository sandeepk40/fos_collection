// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_accounts_filters_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllocatedAccountsFiltersResponseModel
    _$AllocatedAccountsFiltersResponseModelFromJson(
            Map<String, dynamic> json) =>
        AllocatedAccountsFiltersResponseModel(
          status: json['status'] as String? ?? '',
          accountFilterData: json['data'] == null
              ? null
              : AllocatedAccountFilterData.fromJson(
                  json['data'] as Map<String, dynamic>),
          errorCode: json['errorCode'] as String? ?? '',
          errorResponse: json['errorMessages'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorMessages'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$AllocatedAccountsFiltersResponseModelToJson(
        AllocatedAccountsFiltersResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.accountFilterData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AllocatedAccountFilterData _$AllocatedAccountFilterDataFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountFilterData(
      filterData: (json['filterData'] as List<dynamic>?)
              ?.map((e) => FilterData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$AllocatedAccountFilterDataToJson(
        AllocatedAccountFilterData instance) =>
    <String, dynamic>{
      'filterData': instance.filterData,
    };

FilterData _$FilterDataFromJson(Map<String, dynamic> json) => FilterData(
      type: json['Type'] as String? ?? '',
      values: (json['values'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      typeDisplayName: json['TypeDisplayName'] as String? ?? '',
      multiSelect: json['multiSelect'] as bool? ?? false,
      displayOrder: json['DisplayOrder'] as int? ?? 0,
    );

Map<String, dynamic> _$FilterDataToJson(FilterData instance) =>
    <String, dynamic>{
      'Type': instance.type,
      'values': instance.values,
      'TypeDisplayName': instance.typeDisplayName,
      'multiSelect': instance.multiSelect,
      'DisplayOrder': instance.displayOrder,
    };
