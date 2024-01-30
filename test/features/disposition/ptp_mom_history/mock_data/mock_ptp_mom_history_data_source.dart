import "dart:convert";

import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/data/datasource/remote/ptp_mom_history_api.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/data/model/ptp_mom_history_res_model.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/domain/entities/ptp_mom_history_entity.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/domain/repositories/ptp_mom_history_repository.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/presentation/bloc/ptp_mom_history_bloc.dart";
import "package:fos_collection/features/disposition/ptp_mom_history/presentation/ui/ptp_mom_history_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:retrofit/retrofit.dart";

import "../../../common/testable_widget_wrapper.dart";

final ptpMomHistroySucsessResponse =
    json.decode('''{"status":"success","data":{"dispositionHistory":[
    {
        "referenceNumber": "LOREM15687",
        "modeOfContact": "Visit",
        "creationDate": "2023-12-25",
        "disposition": "Non-contactable",
        "subDisposition": "Door locked",
        "actionCode": "PTP"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "PTP_WALKIN_BR"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "PTP_WALKIN_BR"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "MOM"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "MOM"
      }
      ]
    }}''');

final ptpMomHistroySucsessResponseListEmpty =
    json.decode('''{"status":"success","data":{"dispositionHistory":[]
    }}''');

final ptpMomHistroyFailureResponse =
json.decode('''{"status":"failure","data":{"dispositionHistory":[]
    }}''');

PtpMomHistoryDataEntity ptpMomHistoryDataEntity =
    PtpMomHistoryDataEntity(ptpMomHistory: []);

PtpMomHistoryRespModel ptpMomHistorySuccessRes =
    PtpMomHistoryRespModel.fromJson(ptpMomHistroySucsessResponse);

PtpMomHistoryRespModel ptpMomHistoryFailureRes =
PtpMomHistoryRespModel.fromJson(ptpMomHistroyFailureResponse);

PtpMomHistoryRespModel ptpMomHistorySuccessResListempty =
PtpMomHistoryRespModel.fromJson(ptpMomHistroySucsessResponseListEmpty);

class MockPtpMomHistoryApi extends Mock implements PtpMomHistoryApi {
  @override
  Future<PtpMomHistoryRespModel> fetchPtpMomHistory(String? hpaNumber) async {
    return ptpMomHistorySuccessRes;
  }
}

class MockPtpMomHistoryApiEmptyList extends Mock implements PtpMomHistoryApi {
  @override
  Future<PtpMomHistoryRespModel> fetchPtpMomHistory(String? hpaNumber) async {
    return ptpMomHistorySuccessResListempty;
  }
}

class MockPtpMomHistoryApiFailure extends Mock implements PtpMomHistoryApi {
  @override
  Future<PtpMomHistoryRespModel> fetchPtpMomHistory(String? hpaNumber) async {
    return ptpMomHistoryFailureRes;
  }
}

class MockPtpMomHistoryBlocBloc extends Mock implements PtpMomHistoryBloc {
  MockPtpMomHistoryBlocBloc({PtpMomHistoryRepository? ptpMomHistoryRepository});
}

class MockNetworkConnectivityInfoNotConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return false;
  }
}

class MockNetworkConnectivityInfoConnected extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockPTPMOMRepositorySucess extends Mock
    implements PtpMomHistoryRepository {
  @override
  Future<Result<PtpMomHistoryDataEntity>> fetchPtpMomHistory(
      String hpaNumber) async {
    return Result.success(ptpMomHistoryDataEntity);
  }
}

class MockPtpMomHistoryActions extends Mock implements PtpMomHistoryActions {
  @override
  void onBackButtonTap() {}

  @override
  void onTapPtpMomHistoryFilter(
      BuildContext context, PtpMomHistoryFilterType ptpMomHistoryFilterType) {}

  @override
  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void onTapSearchHpa(BuildContext context, {String hpaNumber = ""}) {}
}

class MockDio extends Mock implements Dio {}
