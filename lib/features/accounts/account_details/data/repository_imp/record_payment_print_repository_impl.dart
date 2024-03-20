import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/post_api_db.dart";
import "package:realm/realm.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../network/network_service.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../../domain/repositories/record_payment_print_repository.dart";
import "../datasource/remote/record_payment_print_api.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";

import "../model/record_print_request_model.dart";
import "../model/record_print_response_model.dart";

class RecordPaymentPrintRepositoryImpl extends RecordPaymentPrintRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RecordPrintApi _recordPrintApi;
  late OutboundSyncEventDBSource _dataSource;
  late AllocatedAccountSyncDBSource _allocatedAccountSyncDBSource;

  RecordPaymentPrintRepositoryImpl(
      {required this.networkInfo,
      required RecordPrintApi? recordPrintApi,
      OutboundSyncEventDBSource? dataSource,
      AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource}) {
    _recordPrintApi =
        recordPrintApi ?? RecordPrintApi(CollectionNetworkClient().dio);
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
    _allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<bool>> paymentRecordReceipt(
      {required RecordPrintRequestModel recordPrintRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      bool isReceiptPrintableFlag =
          await _allocatedAccountSyncDBSource.updateReceiptsPrintableFlag(
              receiptNoFlag: true,
              receiptNo: recordPrintRequestModel.receiptNo);

      bool isRecordSaved = await _dataSource.addPostRecord(
          dbModel: PostApiDB(
        ObjectId().toString(),
        apiName: APIName.recordPrint.name,
        apiRequestBody: jsonEncode(recordPrintRequestModel),
      ));

      if (isReceiptPrintableFlag && isRecordSaved) {
        return Result.success(true);
      }
    }
    try {
      var response = await _recordPrintApi.recordPrint(
          recordPrintRequestModel: recordPrintRequestModel);
      RecordPrintResponseModel responseModel = response.data;
      switch (checkResponseStatus(responseModel.status)) {
        case APIStatus.success:
          return Result.success(true);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
