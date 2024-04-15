import "dart:convert";

import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/disposition/history/data/datasource/remote/disposition_history_api.dart";
import "package:fos_collection/features/disposition/history/data/model/disposition_history_res_model.dart";
import "package:fos_collection/features/disposition/history/domain/entities/disposition_history_entity.dart";
import "package:fos_collection/features/disposition/history/domain/repositories/disposition_history_repository.dart";
import "package:fos_collection/features/disposition/history/presentation/bloc/disposition_history_bloc.dart";
import "package:fos_collection/features/disposition/history/presentation/ui/disposition_history_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

import "../../../common/testable_widget_wrapper.dart";

final ptpMomHistroySucsessResponse = json.decode('''{"status":"success","data":[
    {
        "referenceNumber": "LOREM15687",
        "modeOfContact": "Visit",
        "creationDate": "2024-02-14T06:13:11.063417",
        "disposition": "Non-contactable",
        "subDisposition": "Door locked",
        "actionCode": "PTP"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2024-02-14T06:13:11.063417",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "PTP_WALKIN_BR"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2024-02-14T06:13:11.063417",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "PTP_WALKIN_BR"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2024-02-14T06:13:11.063417",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "MOM"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2024-02-14T06:13:11.063417",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "MOM"
      }
      ]
    }''');

final ptpMomHistroySucsessResponseListEmpty =
    json.decode('''{"status":"success","data":[]
    }''');

final ptpMomHistroyFailureResponse =
    json.decode('''{"status":"failure","data":[]
    }''');

List<DispositionHistoryEntity> ptpMomHistoryDataEntity = [];

DispositionHistoryRespModel ptpMomHistorySuccessRes =
    DispositionHistoryRespModel.fromJson(ptpMomHistroySucsessResponse);

DispositionHistoryRespModel ptpMomHistoryFailureRes =
    DispositionHistoryRespModel.fromJson(ptpMomHistroyFailureResponse);

DispositionHistoryRespModel ptpMomHistorySuccessResListempty =
    DispositionHistoryRespModel.fromJson(ptpMomHistroySucsessResponseListEmpty);

class MockDispositionHistoryApi extends Mock implements DispositionHistoryApi {
  @override
  Future<DispositionHistoryRespModel> fetchDispositionHistory(
      String? hpaNumber) async {
    return ptpMomHistorySuccessRes;
  }
}

class MockDispositionHistoryApiEmptyList extends Mock
    implements DispositionHistoryApi {
  @override
  Future<DispositionHistoryRespModel> fetchDispositionHistory(
      String? hpaNumber) async {
    return ptpMomHistorySuccessResListempty;
  }
}

class MockDispositionHistoryApiFailure extends Mock
    implements DispositionHistoryApi {
  @override
  Future<DispositionHistoryRespModel> fetchDispositionHistory(
      String? hpaNumber) async {
    return ptpMomHistoryFailureRes;
  }
}

class MockDispositionHistoryBlocBloc extends Mock
    implements DispositionHistoryBloc {
  MockDispositionHistoryBlocBloc(
      {DispositionHistoryRepository? ptpMomHistoryRepository});
}

class MockNetworkConnectivityInfoNotConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return false;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return false;
  }
}

class MockNetworkConnectivityInfoConnected extends Mock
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

class MockPTPMOMRepositorySucess extends Mock
    implements DispositionHistoryRepository {
  @override
  Future<Result<List<DispositionHistoryEntity>>> fetchDispositionHistory(
      String hpaNumber) async {
    return Result.success(ptpMomHistoryDataEntity);
  }
}

class MockDispositionHistoryActions extends Mock
    implements DispositionHistoryActions {
  @override
  void onBackButtonTap() {}

  void onTapDispositionHistoryFilter(BuildContext context,
      DispositionHistoryFilterType ptpMomHistoryFilterType) {}

  @override
  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void onTapSearchHpa(BuildContext context, {String hpaNumber = ""}) {}
}

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

class MockDio extends Mock implements Dio {}
