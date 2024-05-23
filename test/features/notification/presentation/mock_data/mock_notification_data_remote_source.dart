import "dart:convert";

import "package:fos_collection/features/notifications/data/datasource/remote/notifications_api.dart";
import "package:fos_collection/features/notifications/data/model/notifications_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final getNotificationsAPIResponse = json.decode(
    '''{"status":"success","data":[{"notification-type":"NACH_NOTIFICATIONS","notification-data":[{"loanaccountnumber":"7652625","notificationid":1,"allocatedUser":"100005925","nachstatus":"Declined","notificationdatetime":"2024-05-15T13:00:51Z"}]}]}''');

final getNotificationsAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockNotificationsSuccessApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value =
        NotificationsResponseModel.fromJson(getNotificationsAPIResponse);
    return Future.value(value);
  }
}

class MockNotificationsNoDataApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value =
        NotificationsResponseModel.fromJson(getNotificationsAPINoDataResponse);
    return Future.value(value);
  }
}

class MockNotificationsFailureApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value = NotificationsResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}
