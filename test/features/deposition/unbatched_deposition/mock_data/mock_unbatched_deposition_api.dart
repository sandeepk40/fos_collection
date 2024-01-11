import "dart:convert";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/datasource/remote/unbatched_deposition_api.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/data/model/deposition_response_model.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/unbatched_deposition_actions.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final unBatchedPaymentListResponse = json.decode('''{
  "status": "SUCCESS",
  "data": {
    "cash": [
      {
        "receiptNo": "1004260261",
        "hpaNo": "6564049",
        "receiptAmount": 10000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Anjali Shah",
        "accountType": "FINNONE",
        "branch": "JNP"
      },
      {
        "receiptNo": "1004260262",
        "hpaNo": "6564050",
        "receiptAmount": 10000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Sharad Dusane",
        "accountType": "FINNONE",
        "branch": "JNP"
      }
    ],
    "totalCashAmount": 20000,
    "totalCashReceipts": 2,
    "cheque": [
      {
        "receiptNo": "1004260263",
        "hpaNo": "6564051",
        "receiptAmount": 11000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Rajnikant Gaikwad",
        "accountType": "FINNONE",
        "branch": "JNP"
      },
      {
        "receiptNo": "1004260264",
        "hpaNo": "6564052",
        "receiptAmount": 11000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Amit Jha",
        "accountType": "FINNONE",
        "branch": "JNP"
      }
    ],
    "totalChequeAmount": 22000,
    "totalChequeReceipts": 2,
    "DD": [
      {
        "receiptNo": "1004260265",
        "hpaNo": "6564053",
        "receiptAmount": 25000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Rohan Pulgaonkar",
        "accountType": "FINNONE",
        "branch": "JNP"
      },
      {
        "receiptNo": "1004260266",
        "hpaNo": "6564054",
        "receiptAmount": 25000,
        "receiptDate": "19 Jun 2023",
        "customerName": "Musheer Ahmad",
        "accountType": "FINNONE",
        "branch": "JNP"
      }
    ],
    "totalDDAmount": 50000,
    "totalDDReceipts": 2
  }
}''');

class MockUnBatchedDepositionSuccessApi extends Mock
    implements UnBatchedDepositionApi {
  @override
  Future<DepositionResponseModel> fetchUnBatchedPaymentsList() async {
    final value =
        DepositionResponseModel.fromJson(unBatchedPaymentListResponse);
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
  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }
}
