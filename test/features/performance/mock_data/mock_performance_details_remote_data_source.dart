import "package:fos_collection/features/common/user/data/models/user_info_response_model.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/performance/data/datasource/remote/performance_details_api.dart";
import "package:fos_collection/features/performance/data/model/performance_details_response_model.dart";
import "package:mocktail/mocktail.dart";

import "dart:convert";

import "package:network/utils/connectivity_info.dart";

final getPerformanceDetailsAPIResponse = json.decode(
    '''{"status":"success","data":{"reporteePerformanceData":[{"sapCode":"100005761","reporteeName":"Jignesh","contractCount":6,"collectionEfficiencyPercent":23.0,"cdEfficiencyPercent":25.0,"fwdFlowPercent":67.0,"is30Plus6Mob":7.0,"pnpaCount":2.0,"nilOdPercent":22.0,"earlyDeliqPercent":45.0,"cdDueCount":22.0,"ageing0PerfPercent":38.0,"npaResolutionPercent":23.0,"bdBook":2.0,"amountCollected":20000.0,"incentive":1000.0,"employeesOnZeroCollections":false,"ageing1FFPercent":23.0,"ageing2FFPercent":33.0,"ageing3FFPercent":52.0},{"sapCode":"100005595","reporteeName":"Self","contractCount":5,"collectionEfficiencyPercent":23.0,"cdEfficiencyPercent":22.0,"fwdFlowPercent":67.0,"is30Plus6Mob":7.0,"pnpaCount":2.0,"nilOdPercent":22.0,"earlyDeliqPercent":45.0,"cdDueCount":22.0,"ageing0PerfPercent":38.0,"npaResolutionPercent":23.0,"bdBook":2.0,"amountCollected":20000.0,"incentive":1000.0,"employeesOnZeroCollections":false,"ageing1FFPercent":23.0,"ageing2FFPercent":33.0,"ageing3FFPercent":52.0}],"totalContactCount":11}}''');

final getPerformanceDetailsAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

Reportee reportee = Reportee(sapCode: "100005595", userName: "Dinesh");

UserInfoEntity userInfoEntity = UserInfoEntity(
    empCode: "24004088",
    name: "Amit",
    designationCode: "L4DH",
    branchCode: "HO",
    emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
    mobileNo: "9678006780",
    userRole: UserRole.businessAndCollections,
    userType: UserType.blm,
    userAccessType: UserAccessType.fieldExecutive,
    reporteesList: [reportee]);


class MockPerformanceDetailsSuccessApi extends Mock
    implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel>
      getReporteesPerformanceDetails() async {
    final value = PerformanceDetailsResponseModel.fromJson(
        getPerformanceDetailsAPIResponse);
    return Future.value(value);
  }
}

class MockPerformanceDetailsNoResponseApi extends Mock
    implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel>
      getReporteesPerformanceDetails() async {
    final value = PerformanceDetailsResponseModel.fromJson(
        getPerformanceDetailsAPINoDataResponse);
    return Future.value(value);
  }
}

class MockPerformanceDetailsFailureApi extends Mock
    implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel>
      getReporteesPerformanceDetails() async {
    final value = PerformanceDetailsResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockUserInfo extends Mock implements UserInfoRepository {
  @override
  Future<UserInfoEntity> getUserInfo() async {
    final value = userInfoEntity;
    return Future.value(value);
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
