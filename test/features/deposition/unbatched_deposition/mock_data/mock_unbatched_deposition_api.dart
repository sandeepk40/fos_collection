import "dart:convert";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/payment_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_actions.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final depositionResponse = json.decode('''{
  "status": "success",
  "data": {
    "unbatchedPayments": {
      "cash": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": false
        }
      ],
      "totalCashAmount": 503300,
      "totalCashReceipts": 1,
      "cheque": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": true
        }
      ],
      "totalChequeAmount": 0,
      "totalChequeReceipts": 0,
      "dd": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": false
        },
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": true
        }
      ],
      "totalDDAmount": 0,
      "totalDDReceipts": 0
    }
    }
}''');

final depositionResponseWithRejectedPis = json.decode('''{
  "status": "success",
  "data": {
    "unbatchedPayments": {
      "cash": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": false
        }
      ],
      "totalCashAmount": 503300,
      "totalCashReceipts": 1,
      "cheque": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": true
        }
      ],
      "totalChequeAmount": 0,
      "totalChequeReceipts": 0,
      "dd": [
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": false
        },
        {
          "receiptNo": "5550000000008",
          "hpaNo": "A33333",
          "receiptAmount": 503300,
          "receiptDate": "2024-01-23T13:16:53.723195",
          "customerName": "Jetha lal",
          "branch": null,
          "accountType": "FINNONE",
          "errorReportedDate": "2024-01-23",
          "hasError": true
        }
      ],
      "totalDDAmount": 0,
      "totalDDReceipts": 0
    },
    "rejectedPis": {
      "payInSlipNo": "A-100006041100524095230",
      "status": "REJECTED",
      "totalAmount": 8300,
      "totalReceipts": 5,
      "pisCreationDate": "2024-05-10T09:52:30.972414",
      "placeOfDeposit": "Bank",
      "paymentMode": "CASH",
      "branchName": "PUNJAB NATIONAL BANK-C/C 178",
      "branchCode": "1087",
      "reason": "excess amount submitted",
      "reasonType": "EXCESS_AMOUNT_SUBMITTED",
      "tcCode": "PNB",
      "receiptDetails": [
       
        
        {
          "receiptNo": "700000002528",
          "hpaNo": "7993756",
          "receiptAmount": 3000,
          "receiptDate": "2024-05-10T08:13:48.211861",
          "customerName": "MR. SACHIN SURESH PENDHARI",
          "branch": "ATM",
          "status": "COMPLETED",
          "accountType": "AUTOFIN"
        },
        {
          "receiptNo": "700000002527",
          "hpaNo": "6968545",
          "receiptAmount": 2500,
          "receiptDate": "2024-05-10T08:12:37.549407",
          "customerName": "M/S. TECHNODREAMS CREATION PVT LTD",
          "branch": "BOI",
          "status": "COMPLETED",
          "accountType": "AUTOFIN"
        },
        {
          "receiptNo": "700000002526",
          "hpaNo": "6308739",
          "receiptAmount": 1000,
          "receiptDate": "2024-05-10T07:03:45.552264",
          "customerName": "M/S. MEP INFRASTRUCTURE DEVELOPERS LIMITED",
          "branch": "GRE",
          "status": "COMPLETED",
          "accountType": "AUTOFIN"
        }
      ],
      "ackSlips": [
        {
          "ackName": "1715851297813_file.jpg",
          "acknowledgementSlip": "",
          "ackIndex": "5682575"
        },
        {
          "ackName": "1715851297813_file.jpg",
          "acknowledgementSlip": "",
          "ackIndex": "5682577"
        }
      ],
      "isCashCollectedOffline": false
    }
  }
}''');

final depositionUnBatchedPaymentEmptyListResponse = json.decode('''{
  "status": "SUCCESS",
  "data": {
    
  }
}''');
final depositionFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Something went wrong !..."]}}''');

class MockDepositionPaymentSuccessApi extends Mock
    implements DepositionPaymentApi {
  @override
  Future<DepositionResponseModel> fetchPaymentDepositionList() async {
    final value = DepositionResponseModel.fromJson(depositionResponse);
    return Future.value(value);
  }
}

class MockDepositionPaymentWithRejectedPisSuccessApi extends Mock
    implements DepositionPaymentApi {
  @override
  Future<DepositionResponseModel> fetchPaymentDepositionList() async {
    final value =
        DepositionResponseModel.fromJson(depositionResponseWithRejectedPis);
    return Future.value(value);
  }
}

class MockCreatePISSuccessApi extends Mock implements CreatePayInSlipApi {
  CreatePayInSlipRequestModel createPayInSlipRequestModel =
      CreatePayInSlipRequestModel(paymentMode: "Cash", paymentCollections: [
    PaymentCollections(
      receiptNo: "1004260261",
      hpaNO: "6564049",
      receiptAmount: 10000,
      receiptDate: "2023-12-19",
      customerName: "Anjali Shah",
      accountType: "FINNONE",
      branch: "JNP",
    )
  ]);
  @override
  Future<CreatePayInSlipResponseModel> createPayInSlipService(
      {required CreatePayInSlipRequestModel
          createPayInSlipRequestModel}) async {
    return Future.value(CreatePayInSlipResponseModel(
        status: "success",
        data: Data(
            message: "Pay-in slip generated successfully",
            payInSlipNo: ["122334"])));
  }
}

class MockCreatePISRectifyPisSuccessApi extends Mock
    implements CreatePayInSlipApi {
  CreatePayInSlipRequestModel createPayInSlipRequestModel =
      CreatePayInSlipRequestModel(paymentMode: "Cash", paymentCollections: [
    PaymentCollections(
      receiptNo: "1004260261",
      hpaNO: "6564049",
      receiptAmount: 10000,
      receiptDate: "2023-12-19",
      customerName: "Anjali Shah",
      accountType: "FINNONE",
      branch: "JNP",
    )
  ]);
  @override
  Future<CreatePayInSlipResponseModel> createPayInSlipService(
      {required CreatePayInSlipRequestModel
          createPayInSlipRequestModel}) async {
    return Future.value(
      CreatePayInSlipResponseModel(
        status: "success",
        data: Data(
          message: "Please resolve the conflicting receipts to proceed",
        ),
      ),
    );
  }
}

class MockUnBatchedDepositionEmptyResponseApi extends Mock
    implements DepositionPaymentApi {
  @override
  Future<DepositionResponseModel> fetchPaymentDepositionList() async {
    final value = DepositionResponseModel.fromJson(
        depositionUnBatchedPaymentEmptyListResponse);
    return Future.value(value);
  }
}

class MockDepositionPaymentFailureApi extends Mock
    implements DepositionPaymentApi {
  @override
  Future<DepositionResponseModel> fetchPaymentDepositionList() async {
    final value = DepositionResponseModel.fromJson(depositionFailureResponse);
    return Future.value(value);
  }
}

class MockUnbatchedDepositionActions extends Mock
    implements UnbatchedDepositionActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> onViewPISKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(viewPayInSlipScreen);
  }

  @override
  Future<void> onRemoveErrReceiptsKebabMenuTap(context) async {
    collectionGlobalNavigatorKey.currentState?.push(onRemoveErrReceiptScreen);
  }

  @override
  Future<void> onCancelPISKebabMenuTap(context) async {
    collectionGlobalNavigatorKey.currentState?.push(onCancelPisScreen);
  }

  @override
  Future<void> onReportErrorKebabMenuTap(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState?.push(onReportErrorScreen);
  }

  @override
  Future<void> navigateToBankBranchDeposition(BuildContext context,
      {required DepositionDataState state,
      required double totalAmountSelectedReceipts}) async {
    collectionGlobalNavigatorKey.currentState?.push(bankBranchDepositionScreen);
  }
}

class MockSystemStatusManager extends Mock implements SystemStatusManager {
  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }

  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }
}

class MockSystemStatusErrorManager extends Mock implements SystemStatusManager {
  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }

  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.gps];
  }
}
