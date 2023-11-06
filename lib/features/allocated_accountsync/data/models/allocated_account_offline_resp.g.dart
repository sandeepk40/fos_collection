// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_offline_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllocatedAccountOfflineResp _$AllocatedAccountOfflineRespFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineResp(
      status: json['status'] as String,
      data: json['data'] == null
          ? null
          : AllocatedAccountOfflineDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AllocatedAccountOfflineRespToJson(
        AllocatedAccountOfflineResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AllocatedAccountOfflineDataResp _$AllocatedAccountOfflineDataRespFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineDataResp(
      allocatedAccounts: (json['allocatedAccounts'] as List<dynamic>)
          .map((e) =>
              AllocatedAccountOfflineModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: json['totalCount'] as int?,
    );

Map<String, dynamic> _$AllocatedAccountOfflineDataRespToJson(
        AllocatedAccountOfflineDataResp instance) =>
    <String, dynamic>{
      'allocatedAccounts': instance.allocatedAccounts,
      'totalCount': instance.totalCount,
    };

AllocatedAccountOfflineModel _$AllocatedAccountOfflineModelFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineModel(
      firstName: json['firstName'] as String,
      middleName: json['middleName'] as String?,
      fatherName: json['fatherName'] as String?,
      lastName: json['lastName'] as String,
      loanAccountNumber: json['loanAccountNumber'] as String,
      overdueDemand: (json['overdueDemand'] as num?)?.toDouble(),
      currentDemand: (json['currentDemand'] as num?)?.toDouble(),
      riskRating: json['riskRating'] as String,
      dueDate: json['dueDate'] as String?,
      openingDPD: json['openingDPD'] as String?,
      currentDPD: json['currentDPD'] as String?,
      badDebtDate: json['badDebtDate'] as String?,
      lastEMIDate: json['lastEMIDate'] as String?,
      accountStatus: json['accountStatus'] as String,
      openPTP: json['openPTP'] as bool?,
      brokenPTP: json['brokenPTP'] as bool?,
      allocationDate: json['allocationDate'] as String?,
      assetClassificationNPA: json['assetClassification-NPA'] as bool?,
      partiallyPaid: json['partiallyPaid'] as bool?,
      unpaidForThisMonth: json['unpaidForThisMonth'] as bool?,
      lastRecieptDate: json['lastRecieptDate'] as String?,
      nextDueDay: json['nextDueDay'] as int?,
      ageing: json['ageing'] as int?,
      paymentFrequency: json['paymentFrequency'] as String?,
      disposalLossDate: json['disposalLossDate'] as String?,
      totalOutstanding: (json['TotalOutstanding'] as num?)?.toDouble(),
      nachStatus: json['nachStatus'] as bool?,
      nonStarter: json['nonStarter'] as bool?,
      supervisorVisit: json['supervisorVisit'] as bool?,
      isPresettlementApproved: json['isPresettlementApproved'] as bool?,
      isSettlementApproved: json['isSettlementApproved'] as bool?,
      isCCReferred: json['isCCReferred'] as bool?,
      ccReferredDate: json['ccReferredDate'] as String?,
      thirtyPlusSixOnBooks: json['30+6onBooks'] as bool?,
      isFollowup: json['isFollowup'] as bool?,
      forwardFlow: json['forwardFlow'] as bool?,
      rollBack: json['rollBack'] as bool?,
      normalised: json['normalised'] as bool?,
      stabilised: json['stabilised'] as bool?,
      fullyPaid: json['fullyPaid'] as bool?,
      lastTwoMonthNoMovement: json['lastTwoMonthNoMovement'] as bool?,
      lastThreeMonthNoMovement: json['lastThreeMonthNoMovement'] as bool?,
      disposalLossAmount: (json['disposalLossAmount'] as num?)?.toDouble(),
      newAllocation: json['newAllocation'] as bool?,
      legalInitiated: json['legalInitiated'] as bool?,
      afc: json['afc'] as bool?,
      vehicleRegNumber: json['vehicleRegNumber'] as String?,
    );

Map<String, dynamic> _$AllocatedAccountOfflineModelToJson(
        AllocatedAccountOfflineModel instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'fatherName': instance.fatherName,
      'lastName': instance.lastName,
      'loanAccountNumber': instance.loanAccountNumber,
      'overdueDemand': instance.overdueDemand,
      'currentDemand': instance.currentDemand,
      'riskRating': instance.riskRating,
      'dueDate': instance.dueDate,
      'openingDPD': instance.openingDPD,
      'currentDPD': instance.currentDPD,
      'badDebtDate': instance.badDebtDate,
      'lastEMIDate': instance.lastEMIDate,
      'accountStatus': instance.accountStatus,
      'openPTP': instance.openPTP,
      'brokenPTP': instance.brokenPTP,
      'allocationDate': instance.allocationDate,
      'assetClassification-NPA': instance.assetClassificationNPA,
      'partiallyPaid': instance.partiallyPaid,
      'unpaidForThisMonth': instance.unpaidForThisMonth,
      'lastRecieptDate': instance.lastRecieptDate,
      'nextDueDay': instance.nextDueDay,
      'ageing': instance.ageing,
      'paymentFrequency': instance.paymentFrequency,
      'disposalLossDate': instance.disposalLossDate,
      'TotalOutstanding': instance.totalOutstanding,
      'nachStatus': instance.nachStatus,
      'nonStarter': instance.nonStarter,
      'supervisorVisit': instance.supervisorVisit,
      'isPresettlementApproved': instance.isPresettlementApproved,
      'isSettlementApproved': instance.isSettlementApproved,
      'isCCReferred': instance.isCCReferred,
      'ccReferredDate': instance.ccReferredDate,
      '30+6onBooks': instance.thirtyPlusSixOnBooks,
      'isFollowup': instance.isFollowup,
      'forwardFlow': instance.forwardFlow,
      'rollBack': instance.rollBack,
      'normalised': instance.normalised,
      'stabilised': instance.stabilised,
      'fullyPaid': instance.fullyPaid,
      'lastTwoMonthNoMovement': instance.lastTwoMonthNoMovement,
      'lastThreeMonthNoMovement': instance.lastThreeMonthNoMovement,
      'disposalLossAmount': instance.disposalLossAmount,
      'newAllocation': instance.newAllocation,
      'legalInitiated': instance.legalInitiated,
      'afc': instance.afc,
      'vehicleRegNumber': instance.vehicleRegNumber,
    };
