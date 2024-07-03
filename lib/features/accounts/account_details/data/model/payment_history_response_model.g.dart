// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_history_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentHistoryResponseModel _$PaymentHistoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    PaymentHistoryResponseModel(
      status: json['status'] as String? ?? '',
      paymentHistoryData: (json['data'] as List<dynamic>?)
          ?.map((e) => PaymentHistoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaymentHistoryResponseModelToJson(
        PaymentHistoryResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.paymentHistoryData,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PaymentHistoryData _$PaymentHistoryDataFromJson(Map<String, dynamic> json) =>
    PaymentHistoryData(
      hpaNo: json['hpaNo'] as String? ?? '',
      paymentHistory: (json['paymentHistory'] as List<dynamic>?)
              ?.map((e) => PaymentsData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      currentNACHMandateStatus: json['natchStatus'] as String? ?? '',
      principalPlaceForBusiness:
          json['principalPlaceForBusiness'] as String? ?? '',
      mahindraFinanceBranchAddress:
          json['mahindraFinanceBranchAddress'] as String? ?? '',
      branch: json['branch'] as String? ?? '',
      state: json['state'] as String? ?? '',
      gstinnumber: json['gstinnumber'] as String? ?? '',
      accountHolderName: json['accountHolderName'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      ifscCode: json['ifscCode'] as String? ?? '',
    );

Map<String, dynamic> _$PaymentHistoryDataToJson(PaymentHistoryData instance) =>
    <String, dynamic>{
      'hpaNo': instance.hpaNo,
      'natchStatus': instance.currentNACHMandateStatus,
      'accountHolderName': instance.accountHolderName,
      'accountNumber': instance.accountNumber,
      'ifscCode': instance.ifscCode,
      'paymentHistory': instance.paymentHistory,
      'principalPlaceForBusiness': instance.principalPlaceForBusiness,
      'mahindraFinanceBranchAddress': instance.mahindraFinanceBranchAddress,
      'branch': instance.branch,
      'state': instance.state,
      'gstinnumber': instance.gstinnumber,
    };

TransactionType _$TransactionTypeFromJson(Map<String, dynamic> json) =>
    TransactionType(
      json['transactionType'] as String? ?? '',
      (json['transactionAmount'] as num?)?.toDouble() ?? 0.0,
      json['insurance'] as String? ?? '',
      transactionErrorMessage: json['transactionErrorMessage'] as String?,
    );

Map<String, dynamic> _$TransactionTypeToJson(TransactionType instance) =>
    <String, dynamic>{
      'transactionType': instance.name,
      'insurance': instance.insurance,
      'transactionAmount': instance.value,
      'transactionErrorMessage': instance.transactionErrorMessage,
    };

DenominationEntity _$DenominationEntityFromJson(Map<String, dynamic> json) =>
    DenominationEntity(
      json['denominationValue'] as String? ?? '',
      json['quantity'] as int? ?? 0,
      (json['amount'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$DenominationEntityToJson(DenominationEntity instance) =>
    <String, dynamic>{
      'denominationValue': instance.value,
      'quantity': instance.quantity,
      'amount': instance.total,
    };

PaymentsData _$PaymentsDataFromJson(Map<String, dynamic> json) => PaymentsData(
      paymentId: json['paymentId'] as int? ?? 0,
      receiptNo: json['receiptNo'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentDate: json['date'] as String? ?? '',
      paymentMode: json['mode'] as String? ?? '',
      denominationList: (json['denomination'] as List<dynamic>?)
              ?.map(
                  (e) => DenominationEntity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      mobileNo: json['mobileNumber'] as String? ?? '',
      instrumentNo: json['instrumentNo'] as String? ?? '',
      instrumentDate: json['instrumentDate'] as String? ?? '',
      ifscCode: json['ifscCode'] as String? ?? '',
      transactionDetails: (json['transactionDetails'] as List<dynamic>?)
              ?.map((e) => TransactionType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      receiptHeaderKey: json['hdrKey'] as String? ?? '',
      refundAmount: (json['refundAmount'] as num?)?.toDouble() ?? 0.0,
      isReceiptPrintable: json['isReceiptPrintable'] as bool? ?? false,
      status: json['status'] as String? ?? '',
      hasError: json['hasError'] as bool? ?? false,
    );

Map<String, dynamic> _$PaymentsDataToJson(PaymentsData instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'receiptNo': instance.receiptNo,
      'hdrKey': instance.receiptHeaderKey,
      'refundAmount': instance.refundAmount,
      'amount': instance.amount,
      'date': instance.paymentDate,
      'mode': instance.paymentMode,
      'denomination': instance.denominationList,
      'mobileNumber': instance.mobileNo,
      'instrumentNo': instance.instrumentNo,
      'instrumentDate': instance.instrumentDate,
      'ifscCode': instance.ifscCode,
      'isReceiptPrintable': instance.isReceiptPrintable,
      'transactionDetails': instance.transactionDetails,
      'status': instance.status,
      'hasError': instance.hasError,
    };
