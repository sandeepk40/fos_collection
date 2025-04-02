// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocated_account_offline_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllocatedAccountOfflineResp _$AllocatedAccountOfflineRespFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineResp(
      status: json['status'] as String? ?? '',
      offlineData: json['data'] == null
          ? null
          : AllocatedAccountOfflineData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AllocatedAccountOfflineRespToJson(
        AllocatedAccountOfflineResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.offlineData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

AllocatedAccountOfflineData _$AllocatedAccountOfflineDataFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineData(
      allocatedAccounts: (json['allocatedAccounts'] as List<dynamic>?)
              ?.map((e) => e == null
                  ? null
                  : AllocatedAccountOfflineModel.fromJson(
                      e as Map<String, dynamic>))
              .toList() ??
          [],
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AllocatedAccountOfflineDataToJson(
        AllocatedAccountOfflineData instance) =>
    <String, dynamic>{
      'allocatedAccounts': instance.allocatedAccounts,
      'totalCount': instance.totalCount,
    };

AllocatedAccountOfflineModel _$AllocatedAccountOfflineModelFromJson(
        Map<String, dynamic> json) =>
    AllocatedAccountOfflineModel(
      firstName: json['firstName'] as String? ?? '',
      middleName: json['middleName'] as String? ?? '',
      fatherName: json['fatherName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      overdueDemand: (json['overdueDemand'] as num?)?.toDouble() ?? 0.0,
      currentDemand: (json['currentDemand'] as num?)?.toDouble() ?? 0.0,
      riskRating: json['riskRating'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      openingDPD: json['openingDPD'] as String? ?? '',
      currentDPD: json['currentDPD'] as String? ?? '',
      badDebtDate: json['badDebtDate'] as String? ?? '',
      lastEMIDate: json['lastEMIDate'] as String? ?? '',
      accountStatus: json['accountStatus'] as String? ?? '',
      openPTP: json['openPTP'] as bool? ?? false,
      brokenPTP: json['brokenPTP'] as bool? ?? false,
      is3BrokenPTP: json['is3BrokenPTP'] as bool? ?? false,
      allocationDate: json['allocationDate'] as String? ?? '',
      assetClassificationNPA: json['assetClassification-NPA'] as bool? ?? false,
      partiallyPaid: json['partiallyPaid'] as bool? ?? false,
      unpaidForThisMonth: json['unpaidForThisMonth'] as bool? ?? false,
      lastRecieptDate: json['lastRecieptDate'] as String? ?? '',
      nextDueDay: json['nextDueDay'] as String? ?? '0',
      ageing: (json['ageing'] as num?)?.toInt() ?? 0,
      paymentFrequency: json['paymentFrequency'] as String? ?? '',
      disposalLossDate: json['disposalLossDate'] as String? ?? '',
      totalOutstanding: (json['TotalOutstanding'] as num?)?.toDouble() ?? 0.0,
      nachStatus: json['nachStatus'] as bool? ?? false,
      nonStarter: json['nonStarter'] as bool? ?? false,
      supervisorVisit: json['supervisorVisit'] as bool? ?? false,
      isPresettlementApproved:
          json['isPresettlementApproved'] as bool? ?? false,
      isSettlementApproved: json['isSettlementApproved'] as bool? ?? false,
      isCCReferred: json['isCCReferred'] as bool? ?? false,
      ccReferredDate: json['ccReferredDate'] as String? ?? '',
      thirtyPlusSixOnBooks: json['30+6onBooks'] as bool? ?? false,
      isFollowup: json['isFollowup'] as bool? ?? false,
      forwardFlow: json['forwardFlow'] as bool? ?? false,
      rollBack: json['rollBack'] as bool? ?? false,
      normalised: json['normalised'] as bool? ?? false,
      stabilised: json['stabilised'] as bool? ?? false,
      fullyPaid: json['fullyPaid'] as bool? ?? false,
      lastTwoMonthNoMovement: json['lastTwoMonthNoMovement'] as bool? ?? false,
      lastThreeMonthNoMovement:
          json['lastThreeMonthNoMovement'] as bool? ?? false,
      disposalLossAmount:
          (json['disposalLossAmount'] as num?)?.toDouble() ?? 0.0,
      newAllocation: json['newAllocation'] as bool? ?? false,
      legalInitiated: json['legalInitiated'] as bool? ?? false,
      aic: (json['aic'] as num?)?.toDouble() ?? 0.0,
      accountType: json['accountType'] as String? ?? '',
      chequeReturnCharges:
          (json['chequeReturnCharges'] as num?)?.toDouble() ?? 0.0,
      vehicleReleaseCharges:
          (json['vehicleReleaseCharges'] as num?)?.toDouble() ?? 0.0,
      cashHandlingCharges:
          (json['cashHandlingCharges'] as num?)?.toDouble() ?? 0.0,
      legalCharges: (json['legalCharges'] as num?)?.toDouble() ?? 0.0,
      vehicleRegNumber: json['vehicleRegNumber'] as String? ?? '',
      lineOfBusiness: json['lineOfBusiness'] as String? ?? '',
      contractStatus: json['contractStatus'] as String? ?? '',
      clusterId: json['clusterId'] as String? ?? '',
      customerEmail: json['customerEmail'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      repoStatus: json['repoStatus'] as String? ?? '',
      totalOverdue: (json['totalOverdue'] as num?)?.toDouble() ?? 0.0,
      entityName: json['entityName'] as String? ?? '',
      isIndividual: json['isIndivdual'] as bool? ?? false,
      contactNumberList: (json['contactNumbers'] as List<dynamic>?)
              ?.map((e) =>
                  ContactNumberListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      contactAddressList: (json['contactAddress'] as List<dynamic>?)
              ?.map((e) =>
                  ContactAddressListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      loanAccountBranchCode: json['branchCode'] as String? ?? '',
      isCycleDue: json['isCycleDue'] as bool? ?? false,
      isPTP: json['isPTP'] as bool? ?? false,
      ptpDate: json['ptpDate'] as String? ?? '',
      followupDate: json['followupDate'] as String? ?? '',
      vehicleDetails: json['vehicleDetails'] == null
          ? null
          : VehicleDetails.fromJson(
              json['vehicleDetails'] as Map<String, dynamic>),
      loanDetails: json['loanDetails'] == null
          ? null
          : LoanDetails.fromJson(json['loanDetails'] as Map<String, dynamic>),
      linkedLoanCount: (json['linkedLoanCount'] as num?)?.toInt() ?? 0,
      srVisitReqStat: json['srVisitReqStat'] as String? ?? '',
      srVisitStatusDspDate: json['srVisitStatusDspDate'] as String? ?? '',
      srVisitStatusExpDate: json['srVisitStatusExpDate'] as String? ?? '',
      nachOfflineStatus: json['nachOfflineStatus'] as String? ?? '',
      isRepaymentAboveTwoLakh:
          json['isRepaymentAboveTwoLakh'] as bool? ?? false,
      aum: (json['aum'] as num?)?.toDouble() ?? 0.0,
      currentAgeing: (json['currentAgeing'] as num?)?.toInt() ?? 0,
      openingAgeing: (json['openingAgeing'] as num?)?.toInt() ?? 0,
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
      'is3BrokenPTP': instance.is3BrokenPTP,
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
      'aic': instance.aic,
      'chequeReturnCharges': instance.chequeReturnCharges,
      'legalCharges': instance.legalCharges,
      'vehicleReleaseCharges': instance.vehicleReleaseCharges,
      'cashHandlingCharges': instance.cashHandlingCharges,
      'accountType': instance.accountType,
      'vehicleRegNumber': instance.vehicleRegNumber,
      'lineOfBusiness': instance.lineOfBusiness,
      'contractStatus': instance.contractStatus,
      'clusterId': instance.clusterId,
      'customerEmail': instance.customerEmail,
      'customerName': instance.customerName,
      'repoStatus': instance.repoStatus,
      'totalOverdue': instance.totalOverdue,
      'isIndivdual': instance.isIndividual,
      'entityName': instance.entityName,
      'contactNumbers': instance.contactNumberList,
      'contactAddress': instance.contactAddressList,
      'branchCode': instance.loanAccountBranchCode,
      'isPTP': instance.isPTP,
      'isCycleDue': instance.isCycleDue,
      'ptpDate': instance.ptpDate,
      'followupDate': instance.followupDate,
      'vehicleDetails': instance.vehicleDetails,
      'loanDetails': instance.loanDetails,
      'linkedLoanCount': instance.linkedLoanCount,
      'srVisitReqStat': instance.srVisitReqStat,
      'srVisitStatusDspDate': instance.srVisitStatusDspDate,
      'srVisitStatusExpDate': instance.srVisitStatusExpDate,
      'nachOfflineStatus': instance.nachOfflineStatus,
      'isRepaymentAboveTwoLakh': instance.isRepaymentAboveTwoLakh,
      'aum': instance.aum,
      'openingAgeing': instance.openingAgeing,
      'currentAgeing': instance.currentAgeing,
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
      'isMobileNo': instance.isMobileNo,
      'isUnverified': instance.isUnverified,
    };

ContactAddressListModel _$ContactAddressListModelFromJson(
        Map<String, dynamic> json) =>
    ContactAddressListModel(
      primaryBorrowerAddressId:
          (json['primaryBorrowerAddressId'] as num?)?.toInt() ?? 0,
      primaryBorrowerAddressType:
          json['primaryBorrowerAddressType'] as String? ?? '',
      addressLine1: json['addressLine1'] as String? ?? '',
      addressLine2: json['addressLine2'] as String? ?? '',
      addressLine3: json['addressLine3'] as String? ?? '',
      state: json['state'] as String? ?? '',
      city: json['city'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      invalidAddress: json['invalidAddress'] as bool? ?? false,
    );

Map<String, dynamic> _$ContactAddressListModelToJson(
        ContactAddressListModel instance) =>
    <String, dynamic>{
      'primaryBorrowerAddressId': instance.primaryBorrowerAddressId,
      'primaryBorrowerAddressType': instance.primaryBorrowerAddressType,
      'addressLine1': instance.addressLine1,
      'addressLine2': instance.addressLine2,
      'addressLine3': instance.addressLine3,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'invalidAddress': instance.invalidAddress,
    };

VehicleDetails _$VehicleDetailsFromJson(Map<String, dynamic> json) =>
    VehicleDetails(
      serialNumber: json['serialNumber'] as String? ?? '',
      vehicleMakeAndModel: json['vehicleMakeAndModel'] as String? ?? '',
    )..vehicleColour = json['vehicleColour'] as String? ?? '';

Map<String, dynamic> _$VehicleDetailsToJson(VehicleDetails instance) =>
    <String, dynamic>{
      'serialNumber': instance.serialNumber,
      'vehicleMakeAndModel': instance.vehicleMakeAndModel,
      'vehicleColour': instance.vehicleColour,
    };

LoanDetails _$LoanDetailsFromJson(Map<String, dynamic> json) => LoanDetails(
      loanAccountNumber: json['loanAccountNumber'] as String? ?? '',
      nextInstallmentAmout:
          (json['nextInstallmentAmout'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LoanDetailsToJson(LoanDetails instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'nextInstallmentAmout': instance.nextInstallmentAmout,
    };
