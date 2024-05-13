// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'srp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SRPResponseModel _$SRPResponseModelFromJson(Map<String, dynamic> json) =>
    SRPResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : SRPResponseDataModel.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SRPResponseModelToJson(SRPResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

SRPResponseDataModel _$SRPResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    SRPResponseDataModel(
      srpAccountDetails: (json['srpAccountDetails'] as List<dynamic>?)
              ?.map((e) =>
                  SRPAccountDetailsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    )..count = json['count'] as num? ?? 0;

Map<String, dynamic> _$SRPResponseDataModelToJson(
        SRPResponseDataModel instance) =>
    <String, dynamic>{
      'count': instance.count,
      'srpAccountDetails': instance.srpAccountDetails,
    };

SRPAccountDetailsData _$SRPAccountDetailsDataFromJson(
        Map<String, dynamic> json) =>
    SRPAccountDetailsData(
      address: json['address'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',
      srpAccountList: (json['account'] as List<dynamic>?)
              ?.map((e) =>
                  SRPAccountsListData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$SRPAccountDetailsDataToJson(
        SRPAccountDetailsData instance) =>
    <String, dynamic>{
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'account': instance.srpAccountList,
    };

SRPAccountsListData _$SRPAccountsListDataFromJson(Map<String, dynamic> json) =>
    SRPAccountsListData(
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      accountType: json['accountType'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      accountStatus: json['accountStatus'] as String? ?? '',
      overdueDemand: (json['overdueDemand'] as num?)?.toDouble() ?? 0.0,
      currentDemand: (json['currentDemand'] as num?)?.toDouble() ?? 0.0,
      riskRating: json['riskRating'] as String? ?? '',
      openingDPD: json['openingDPD'] as String? ?? '',
      currentDPD: json['currentDPD'] as String? ?? '',
      isCCReferred: json['isCCReferred'] as bool? ?? false,
      dueDate: json['dueDate'] as String? ?? '',
      badDebtDate: json['badDebtDate'] as String? ?? '',
      lastEMIDate: json['lastEMIDate'] as String? ?? '',
      dlDate: json['dlDate'] as String? ?? '',
      disposalLossAmount:
          (json['disposalLossAmount'] as num?)?.toDouble() ?? 0.0,
      disposalLossDate: json['disposalLossDate'] as String? ?? '',
      allocatedUser: json['isAllocatedUser'] as bool? ?? false,
      isAllocatedToMyReportee:
          json['isAllocatedToMyReportee'] as bool? ?? false,
      totalOutstanding: (json['totalOutstanding'] as num?)?.toDouble() ?? 0.0,
      chequeReturnCharges:
          (json['chequeReturnCharges'] as num?)?.toDouble() ?? 0.0,
      vehicleReleaseCharges:
          (json['vehicleReleaseCharges'] as num?)?.toDouble() ?? 0.0,
      cashHandlingCharges:
          (json['cashHandlingCharges'] as num?)?.toDouble() ?? 0.0,
      legalCharges: (json['legalCharges'] as num?)?.toDouble() ?? 0.0,
      aic: (json['aic'] as num?)?.toDouble() ?? 0.0,
      entityName: json['entityName'] as String? ?? '',
      isIndividual: json['isIndivdual'] as bool? ?? true,
      isFollowup: json['isFollowup'] as bool? ?? false,
      isPTP: json['isPTP'] as bool? ?? false,
      isCycleDue: json['isCycleDue'] as bool? ?? false,
      clusterId: json['clusterId'] as String? ?? '',
      contactNumberList: (json['contactNumber'] as List<dynamic>?)
              ?.map((e) =>
                  ContactNumberListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      loanAccountBranchCode: json['branchCode'] as String? ?? '',
      is3BrokenPTP: json['is3BrokenPTP'] as bool? ?? false,
    );

Map<String, dynamic> _$SRPAccountsListDataToJson(
        SRPAccountsListData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'accountType': instance.accountType,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'fatherName': instance.fatherName,
      'lastName': instance.lastName,
      'overdueDemand': instance.overdueDemand,
      'chequeReturnCharges': instance.chequeReturnCharges,
      'legalCharges': instance.legalCharges,
      'vehicleReleaseCharges': instance.vehicleReleaseCharges,
      'cashHandlingCharges': instance.cashHandlingCharges,
      'aic': instance.aic,
      'totalOutstanding': instance.totalOutstanding,
      'currentDemand': instance.currentDemand,
      'riskRating': instance.riskRating,
      'openingDPD': instance.openingDPD,
      'isCCReferred': instance.isCCReferred,
      'dueDate': instance.dueDate,
      'badDebtDate': instance.badDebtDate,
      'lastEMIDate': instance.lastEMIDate,
      'disposalLossAmount': instance.disposalLossAmount,
      'dlDate': instance.dlDate,
      'currentDPD': instance.currentDPD,
      'accountStatus': instance.accountStatus,
      'disposalLossDate': instance.disposalLossDate,
      'isAllocatedUser': instance.allocatedUser,
      'isAllocatedToMyReportee': instance.isAllocatedToMyReportee,
      'isIndivdual': instance.isIndividual,
      'isFollowup': instance.isFollowup,
      'isPTP': instance.isPTP,
      'is3BrokenPTP': instance.is3BrokenPTP,
      'isCycleDue': instance.isCycleDue,
      'entityName': instance.entityName,
      'clusterId': instance.clusterId,
      'contactNumber': instance.contactNumberList,
      'branchCode': instance.loanAccountBranchCode,
    };

ContactNumberListModel _$ContactNumberListModelFromJson(
        Map<String, dynamic> json) =>
    ContactNumberListModel(
      primaryBorrowerContactNumberId:
          json['primaryBorrowerContactNumberId'] as int? ?? 0,
      primaryBorrowerContactNumberType:
          json['primaryBorrowerContactNumberType'] as String? ?? '',
      contactNumber: json['contactNumber'] as String? ?? '',
      invalidContactNumber: json['invalidContactNumber'] as bool? ?? false,
      isMobileNo: json['isMobileNo'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactNumberListModelToJson(
        ContactNumberListModel instance) =>
    <String, dynamic>{
      'primaryBorrowerContactNumberId': instance.primaryBorrowerContactNumberId,
      'primaryBorrowerContactNumberType':
          instance.primaryBorrowerContactNumberType,
      'contactNumber': instance.contactNumber,
      'invalidContactNumber': instance.invalidContactNumber,
      'isMobileNo': instance.isMobileNo,
    };
