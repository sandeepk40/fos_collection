import "dart:convert";

import "package:fos_collection/core/utils/location_helper.dart";
import "package:fos_collection/features/common/user/data/models/user_info_response_model.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/fe_tracking/data/datasource/fe_tracking_api.dart";
import "package:fos_collection/features/fe_tracking/data/model/fe_tracking_response_model.dart";
import "package:geolocator/geolocator.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final feTrackingAPISuccessResponse = json.decode('''
  {
  "status": "success",
  "data": [
    {
      "empCode": "100005737",
      "latitude": "19.0867541",
      "longitude": "72.8859006",
      "updatedDt": "2024-05-07T10:42:36.732799",
      "name": "Somineni Balachnadar",
      "mobileNo": "8074879695"
    },
    {
      "empCode": "100005733",
      "latitude": "16.6805061",
      "longitude": "74.2319987",
      "updatedDt": "2024-05-10T13:20:02.578369",
      "name": "Gopi C",
      "mobileNo": "9810909090"
    }
  ]
}
''');

final feTrackingAPISuccessResponseWithEmptyData = json.decode('''
  {
  "status": "success",
  "data": null
}
''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockNetworkConnectivity extends Mock implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockNetworkConnectivityInfoWithNoInternet extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return false;
  }
}

class MockFETrackingSuccessApi extends Mock implements FETrackingApi {
  @override
  Future<FETrackingResponseModel> getFETrackingList({String? userIds}) async {
    final value =
        FETrackingResponseModel.fromJson(feTrackingAPISuccessResponse);
    value.toJson();
    return Future.value(value);
  }
}

class MockFETrackingSuccessApiWithEmptyData extends Mock
    implements FETrackingApi {
  @override
  Future<FETrackingResponseModel> getFETrackingList({String? userIds}) async {
    final value = FETrackingResponseModel.fromJson(
        feTrackingAPISuccessResponseWithEmptyData);
    value.toJson();
    return Future.value(value);
  }
}

class MockFETrackingFailureApi extends Mock implements FETrackingApi {
  @override
  Future<FETrackingResponseModel> getFETrackingList({String? userIds}) async {
    return Future.value(FETrackingResponseModel.fromJson(failureResponse));
  }
}

class MockLocationHelper extends Mock implements LocationHelper {
  @override
  Future<Position?> getCurrentPosition() async {
    return Future.value(Position(
      latitude: 23.055645,
      longitude: 72.596605,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    ));
  }
}

UserInfoEntity userInfoEntity = UserInfoEntity(
    name: "Swapnil",
    branchCode: "HO",
    designationCode: "L4DH",
    empCode: "24004088",
    emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
    mobileNo: "9678006780",
    userAccessType: UserAccessType.abmOrACM,
    reporteesList: [
      Reportee(userName: "Balachandar", sapCode: "1000005596"),
      Reportee(userName: "iOS", sapCode: "1000005596")
    ]);

UserInfoEntity emptyReportees = UserInfoEntity(
    name: "Swapnil",
    branchCode: "HO",
    designationCode: "L4DH",
    empCode: "24004088",
    emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
    mobileNo: "9678006780",
    userAccessType: UserAccessType.abmOrACM,
    reporteesList: []);

class MockUserInfoRepositoryWithReportees extends Mock
    implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() async {
    return Future.value(userInfoEntity);
  }
}

class MockUserInfoRepositoryEmptyReportees extends Mock
    implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() async {
    return Future.value(emptyReportees);
  }
}
