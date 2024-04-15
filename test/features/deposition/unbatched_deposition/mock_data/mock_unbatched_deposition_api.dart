import "dart:convert";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/create_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/unbatched_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_request_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/create_pay_in_slip_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_actions.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final unBatchedPaymentListResponse = json.decode('''{
  "status": "SUCCESS",
  "data": {
    "cashOnline": [
      {
        "receiptNo": "1004260261",
        "hpaNo": "6564049",
        "receiptAmount": 10000,
        "receiptDate": "2023-12-19",
        "customerName": "Anjali Shah",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": true
      },
      {
        "receiptNo": "1004260261",
        "hpaNo": "6564049",
        "receiptAmount": 10000,
        "receiptDate": "2023-12-19",
        "customerName": "Anjali Shah",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-20",
        "hasError": true
      },
      {
        "receiptNo": "1004260262",
        "hpaNo": "6564050",
        "receiptAmount": 10000,
        "receiptDate": "2023-12-19",
        "customerName": "Sharad Dusane",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": false
      }
    ],
    "totalOnlineCashAmount": 20000,
    "totalOnlineCashReceipts": 2,
    "cheque": [
      {
        "receiptNo": "1004260263",
        "hpaNo": "6564051",
        "receiptAmount": 11000,
        "receiptDate": "2023-12-19",
        "customerName": "Rajnikant Gaikwad",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": true
      },
      {
        "receiptNo": "1004260264",
        "hpaNo": "6564052",
        "receiptAmount": 11000,
        "receiptDate": "2023-12-19",
        "customerName": "Amit Jha",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": false
      }
    ],
    "totalChequeAmount": 22000,
    "totalChequeReceipts": 2,
    "dd": [
      {
        "receiptNo": "1004260265",
        "hpaNo": "6564053",
        "receiptAmount": 25000,
        "receiptDate": "2023-12-19",
        "customerName": "Rohan Pulgaonkar",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": true
      },
      {
        "receiptNo": "1004260266",
        "hpaNo": "6564054",
        "receiptAmount": 25000,
        "receiptDate": "2023-12-19",
        "customerName": "Musheer Ahmad",
        "accountType": "FINNONE",
        "branch": "JNP",
        "errorReportedDate": "2023-12-19",
        "hasError": false
      }
    ],
    "totalDDAmount": 50000,
    "totalDDReceipts": 2
  }
}''');

final unBatchedPaymentEmptyListResponse = json.decode('''{
  "status": "SUCCESS",
  "data": {
    
  }
}''');
final unBatchedFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Something went wrong !..."]}}''');

class MockUnBatchedDepositionSuccessApi extends Mock
    implements UnBatchedDepositionApi {
  @override
  Future<DepositionResponseModel> fetchUnBatchedPaymentsList() async {
    final value =
        DepositionResponseModel.fromJson(unBatchedPaymentListResponse);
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
        data: Data(message: "Pay-in slip generated successfully")));
  }
}

class MockUnBatchedDepositionEmptyResponseApi extends Mock
    implements UnBatchedDepositionApi {
  @override
  Future<DepositionResponseModel> fetchUnBatchedPaymentsList() async {
    final value =
        DepositionResponseModel.fromJson(unBatchedPaymentEmptyListResponse);
    return Future.value(value);
  }
}

class MockUnBatchedDepositionFailureApi extends Mock
    implements UnBatchedDepositionApi {
  @override
  Future<DepositionResponseModel> fetchUnBatchedPaymentsList() async {
    final value = DepositionResponseModel.fromJson(unBatchedFailureResponse);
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
