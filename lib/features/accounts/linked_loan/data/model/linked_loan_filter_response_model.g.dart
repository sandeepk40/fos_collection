// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'linked_loan_filter_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkedLoanFiltersResponseModel _$LinkedLoanFiltersResponseModelFromJson(
        Map<String, dynamic> json) =>
    LinkedLoanFiltersResponseModel(
      status: json['status'] as String? ?? '',
      filterData: (json['data'] as List<dynamic>?)
              ?.map((e) => FilterData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LinkedLoanFiltersResponseModelToJson(
        LinkedLoanFiltersResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.filterData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

LinkedLoanFilterData _$LinkedLoanFilterDataFromJson(
        Map<String, dynamic> json) =>
    LinkedLoanFilterData(
      filterData: (json['filterData'] as List<dynamic>?)
              ?.map((e) => FilterData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$LinkedLoanFilterDataToJson(
        LinkedLoanFilterData instance) =>
    <String, dynamic>{
      'filterData': instance.filterData,
    };

FilterData _$FilterDataFromJson(Map<String, dynamic> json) => FilterData(
      type: json['type'] as String? ?? '',
      values: (json['values'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      typeDisplayName: json['displayName'] as String? ?? '',
      multiSelect: json['multiSelect'] as bool? ?? false,
      displayOrder: json['displayOrder'] as int? ?? 0,
    );

Map<String, dynamic> _$FilterDataToJson(FilterData instance) =>
    <String, dynamic>{
      'type': instance.type,
      'values': instance.values,
      'displayName': instance.typeDisplayName,
      'multiSelect': instance.multiSelect,
      'displayOrder': instance.displayOrder,
    };
