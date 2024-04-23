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
      dataStatus: json['dataStatus'] as String?,
      lastSynced: json['last_synced'] == null
          ? null
          : DateTime.parse(json['last_synced'] as String),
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
      'dataStatus': instance.dataStatus,
      'last_synced': instance.lastSynced?.toIso8601String(),
      'incentiveThisMonth': instance.incentiveThisMonth,
      'performance': instance.performance,
      'myTasks': instance.myTasks,
      'collectionSummary': instance.collectionSummary,
    };

IncentiveThisMonth _$IncentiveThisMonthFromJson(Map<String, dynamic> json) =>
    IncentiveThisMonth(
      xoxodayIncentive: json['xoxodayIncentive'] as num? ?? 0.0,
      xoxodayUrl: json['xoxodayUrl'] as String? ?? '',
    );

Map<String, dynamic> _$IncentiveThisMonthToJson(IncentiveThisMonth instance) =>
    <String, dynamic>{
      'xoxodayIncentive': instance.xoxodayIncentive,
      'xoxodayUrl': instance.xoxodayUrl,
    };

CollectionSummary _$CollectionSummaryFromJson(Map<String, dynamic> json) =>
    CollectionSummary(
      totalCollectionMtd: json['totalCollectionMtd'] as num? ?? -1,
      cashDDChkCollectionMtd: json['cashDDChkCollectionMtd'] as num? ?? -1,
      digitalCollectionMtd: json['digitalCollectionMtd'] as num? ?? -1,
      totalCollectionFtd: json['totalCollectionFtd'] as num? ?? -1,
      cashDDChkCollectionFtd: json['cashDDChkCollectionFtd'] as num? ?? -1,
      digitalCollectionFtd: json['digitalCollectionFtd'] as num? ?? -1,
      activityDetails: json['activityDetails'] == null
          ? null
          : ActivityDetails.fromJson(
              json['activityDetails'] as Map<String, dynamic>),
    )
      ..cashInHandMtd = json['cashInHandMtd'] as num? ?? -1
      ..cashInHandFtd = json['cashInHandFtd'] as num? ?? -1;

Map<String, dynamic> _$CollectionSummaryToJson(CollectionSummary instance) =>
    <String, dynamic>{
      'totalCollectionMtd': instance.totalCollectionMtd,
      'cashDDChkCollectionMtd': instance.cashDDChkCollectionMtd,
      'digitalCollectionMtd': instance.digitalCollectionMtd,
      'cashInHandMtd': instance.cashInHandMtd,
      'totalCollectionFtd': instance.totalCollectionFtd,
      'cashDDChkCollectionFtd': instance.cashDDChkCollectionFtd,
      'digitalCollectionFtd': instance.digitalCollectionFtd,
      'cashInHandFtd': instance.cashInHandFtd,
      'activityDetails': instance.activityDetails,
    };

ActivityDetails _$ActivityDetailsFromJson(Map<String, dynamic> json) =>
    ActivityDetails(
      customerContactedMtd: json['customerContactedMtd'] as num?,
      customerVisitedMtd: json['customerVisitedMtd'] as num?,
      receiptsIssuedMtd: json['receiptsIssuedMtd'] as num?,
      ptpCountMtd: json['ptpCountMtd'] as num?,
      ptpDuevsBrokenMtd: json['ptpDuevsBrokenMtd'] as String? ?? '',
      threePlusBrokenPtpMtd: json['threePlusBrokenPtpMtd'] as num?,
      employeesLoggedInMtd: json['employeesLogedInMTD'] as String? ?? '',
      customerContactedFtd: json['customerContactedFtd'] as num?,
      customerVisitedFtd: json['customerVisitedFtd'] as num?,
      receiptsIssuedFtd: json['receiptsIssuedFtd'] as num?,
      ptpCountFtd: json['ptpCountFtd'] as num?,
      ptpDuevsBrokenFtd: json['ptpDuevsBrokenFtd'] as String? ?? '',
      threePlusBrokenPtpFtd: json['threePlusBrokenPtpFtd'] as num?,
      employeesLoggedInFtd: json['employeesLogedInFTD'] as String? ?? '',
    );

Map<String, dynamic> _$ActivityDetailsToJson(ActivityDetails instance) =>
    <String, dynamic>{
      'customerContactedMtd': instance.customerContactedMtd,
      'customerVisitedMtd': instance.customerVisitedMtd,
      'receiptsIssuedMtd': instance.receiptsIssuedMtd,
      'ptpCountMtd': instance.ptpCountMtd,
      'ptpDuevsBrokenMtd': instance.ptpDuevsBrokenMtd,
      'threePlusBrokenPtpMtd': instance.threePlusBrokenPtpMtd,
      'employeesLogedInMTD': instance.employeesLoggedInMtd,
      'customerContactedFtd': instance.customerContactedFtd,
      'customerVisitedFtd': instance.customerVisitedFtd,
      'receiptsIssuedFtd': instance.receiptsIssuedFtd,
      'ptpCountFtd': instance.ptpCountFtd,
      'ptpDuevsBrokenFtd': instance.ptpDuevsBrokenFtd,
      'threePlusBrokenPtpFtd': instance.threePlusBrokenPtpFtd,
      'employeesLogedInFTD': instance.employeesLoggedInFtd,
    };
