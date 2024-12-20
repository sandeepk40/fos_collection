import "dart:convert";

import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen_search_actions.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../common/testable_widget_wrapper.dart";

final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

class MockHomeScreenSearchActions extends Mock
    implements HomeScreenSearchActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop();
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }

  @override
  Future<void> onPaymentButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop();
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }

  @override
  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":[""]}}''');

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(onlineCallResponse);
    return Future.value(value);
  }
}

class MockOnlineCallFailureApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockCallStatusCompletedApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final CallStatusResponseModel response = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
            callId: "123456", message: "test", status: "COMPLETED"));

    return Future.value(response);
  }
}

class MockCallStatusFailureApi extends Mock implements CallStatusApi {
  // @override
  // Future<OnlineCallResponseModel> requestOnlineCall(
  //     {OnlineCallRequestModel? onlineCallRequestModel}) async {
  //   final value = OnlineCallResponseModel.fromJson(failureResponse);
  //   return Future.value(value);
  // }
}
