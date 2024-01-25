// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landing_page_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LandingPageResponseModel _$LandingPageResponseModelFromJson(
        Map<String, dynamic> json) =>
    LandingPageResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : CollectionDashboard.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LandingPageResponseModelToJson(
        LandingPageResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

CollectionDashboard _$CollectionDashboardFromJson(Map<String, dynamic> json) =>
    CollectionDashboard(
      incentiveThisMonth: json['incentiveThisMonth'] == null
          ? null
          : IncentiveThisMonth.fromJson(
              json['incentiveThisMonth'] as Map<String, dynamic>),
      performance: (json['performance'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as num?),
          ) ??
          {},
      myTasks: (json['myTasks'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as num?),
          ) ??
          {},
      collectionSummary: json['collectionSummary'] == null
          ? null
          : CollectionSummary.fromJson(
              json['collectionSummary'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectionDashboardToJson(
        CollectionDashboard instance) =>
    <String, dynamic>{
      'incentiveThisMonth': instance.incentiveThisMonth,
      'performance': instance.performance,
      'myTasks': instance.myTasks,
      'collectionSummary': instance.collectionSummary,
    };

IncentiveThisMonth _$IncentiveThisMonthFromJson(Map<String, dynamic> json) =>
    IncentiveThisMonth(
      xoxodayIncentive: json['xoxodayIncentive'] as String? ?? '0.0',
      xoxodayUrl: json['xoxodayUrl'] as String? ?? '',
    );

Map<String, dynamic> _$IncentiveThisMonthToJson(IncentiveThisMonth instance) =>
    <String, dynamic>{
      'xoxodayIncentive': instance.xoxodayIncentive,
      'xoxodayUrl': instance.xoxodayUrl,
    };

CollectionSummary _$CollectionSummaryFromJson(Map<String, dynamic> json) =>
    CollectionSummary(
      totalCollectionMtd: json['totalCollectionMtd'] as num? ?? 0.0,
      cashDDChkCollectionMtd: json['cashDDChkCollectionMtd'] as num? ?? 0.0,
      digitalCollectionMtd: json['digitalCollectionMtd'] as num? ?? 0.0,
      totalCollectionFtd: json['totalCollectionFtd'] as num? ?? 0.0,
      cashDDChkCollectionFtd: json['cashDDChkCollectionFtd'] as num? ?? 0.0,
      digitalCollectionFtd: json['digitalCollectionFtd'] as num? ?? 0.0,
      activityDetails: json['activityDetails'] == null
          ? null
          : ActivityDetails.fromJson(
              json['activityDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectionSummaryToJson(CollectionSummary instance) =>
    <String, dynamic>{
      'totalCollectionMtd': instance.totalCollectionMtd,
      'cashDDChkCollectionMtd': instance.cashDDChkCollectionMtd,
      'digitalCollectionMtd': instance.digitalCollectionMtd,
      'totalCollectionFtd': instance.totalCollectionFtd,
      'cashDDChkCollectionFtd': instance.cashDDChkCollectionFtd,
      'digitalCollectionFtd': instance.digitalCollectionFtd,
      'activityDetails': instance.activityDetails,
    };

ActivityDetails _$ActivityDetailsFromJson(Map<String, dynamic> json) =>
    ActivityDetails(
      customerContactedMtd: json['customerContactedMtd'] as num? ?? 0.0,
      customerVisitedMtd: json['customerVisitedMtd'] as num? ?? 0.0,
      receiptsIssuedMtd: json['receiptsIssuedMtd'] as num? ?? 0.0,
      ptpCountMtd: json['ptpCountMtd'] as num? ?? 0.0,
      ptpDuevsBrokenMtd: json['ptpDuevsBrokenMtd'] as String? ?? '',
      customerContactedFtd: json['customerContactedFtd'] as num? ?? 0.0,
      customerVisitedFtd: json['customerVisitedFtd'] as num? ?? 0.0,
      receiptsIssuedFtd: json['receiptsIssuedFtd'] as num? ?? 0.0,
      ptpCountFtd: json['ptpCountFtd'] as num? ?? 0.0,
      ptpDuevsBrokenFtd: json['ptpDuevsBrokenFtd'] as String? ?? '',
    );

Map<String, dynamic> _$ActivityDetailsToJson(ActivityDetails instance) =>
    <String, dynamic>{
      'customerContactedMtd': instance.customerContactedMtd,
      'customerVisitedMtd': instance.customerVisitedMtd,
      'receiptsIssuedMtd': instance.receiptsIssuedMtd,
      'ptpCountMtd': instance.ptpCountMtd,
      'ptpDuevsBrokenMtd': instance.ptpDuevsBrokenMtd,
      'customerContactedFtd': instance.customerContactedFtd,
      'customerVisitedFtd': instance.customerVisitedFtd,
      'receiptsIssuedFtd': instance.receiptsIssuedFtd,
      'ptpCountFtd': instance.ptpCountFtd,
      'ptpDuevsBrokenFtd': instance.ptpDuevsBrokenFtd,
    };
