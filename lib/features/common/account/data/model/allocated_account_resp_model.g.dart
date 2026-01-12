// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_resp_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllocatedAccountRespModel _$AllocatedAccountRespModelFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : AllocatedAccountDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AllocatedAccountRespModelToJson(
        AllocatedAccountRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

AllocatedAccountDataResp _$AllocatedAccountDataRespFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountDataResp(
      allocatedAccounts: (json['allocatedAccounts'] as List<dynamic>?)
              ?.map((e) =>
                  AllocatedAccountModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      focusFlags: (json['focusFlags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$AllocatedAccountDataRespToJson(
        AllocatedAccountDataResp instance) =>
    <String, dynamic>{
      'allocatedAccounts': instance.allocatedAccounts,
      'totalCount': instance.totalCount,
      'focusFlags': instance.focusFlags,
    };

AllocatedAccountModel _$AllocatedAccountModelFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountModel(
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
      customerEmail: json['customerEmail'] as String? ?? '',
      isRepaymentAboveTwoLakh:
          json['isRepaymentAboveTwoLakh'] as bool? ?? false,
      aum: (json['aum'] as num?)?.toDouble() ?? 0.0,
      openingAgeing: (json['openingAgeing'] as num?)?.toInt() ?? 0,
      focusFlag: json['focusFlag'] as String? ?? '',
      currentAgeing: (json['currentAgeing'] as num?)?.toInt() ?? 0,
      nachStatus: json['nachStatus'] as String? ?? 'Inactive',
    );

Map<String, dynamic> _$AllocatedAccountModelToJson(
        AllocatedAccountModel instance) =>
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
      'focusFlag': instance.focusFlag,
      'isCycleDue': instance.isCycleDue,
      'entityName': instance.entityName,
      'clusterId': instance.clusterId,
      'contactNumber': instance.contactNumberList,
      'branchCode': instance.loanAccountBranchCode,
      'customerEmail': instance.customerEmail,
      'isRepaymentAboveTwoLakh': instance.isRepaymentAboveTwoLakh,
      'aum': instance.aum,
      'openingAgeing': instance.openingAgeing,
      'currentAgeing': instance.currentAgeing,
      'nachStatus': instance.nachStatus,
    };

ContactNumberListModel _$ContactNumberListModelFromJson(
        Map<String, dynamic> json) =>
    ContactNumberListModel(
      primaryBorrowerContactNumberId:
          (json['primaryBorrowerContactNumberId'] as num?)?.toInt() ?? 0,
      primaryBorrowerContactNumberType:
          json['primaryBorrowerContactNumberType'] as String? ?? '',
      contactNumber: json['contactNumber'] as String? ?? '',
      invalidContactNumber: json['invalidContactNumber'] as bool? ?? false,
      isMobileNo: json['isMobileNo'] as bool? ?? false,
      isUnverified: json['isUnverified'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactNumberListModelToJson(
        ContactNumberListModel instance) =>
    <String, dynamic>{
      'primaryBorrowerContactNumberId': instance.primaryBorrowerContactNumberId,
      'primaryBorrowerContactNumberType':
          instance.primaryBorrowerContactNumberType,
      'contactNumber': instance.contactNumber,
      'invalidContactNumber': instance.invalidContactNumber,
      'isUnverified': instance.isUnverified,
      'isMobileNo': instance.isMobileNo,
    };
