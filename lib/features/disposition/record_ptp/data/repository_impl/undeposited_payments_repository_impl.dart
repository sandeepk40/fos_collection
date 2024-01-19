import "package:database/collection/undeposited_payments/tables/undeposited_payments_db.dart";
import "package:database/collection/undeposited_payments/undeposited_payments_db_source_impl.dart";
import "undeposited_payments_entity_mapper.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";

import "../../domain/entities/undeposited_payments_entity.dart";
import "../../domain/repositories/undeposited_payments_repository.dart";
import "../datasource/remote/undeposited_payments_api.dart";
import "../model/undeposited_payments_response_model.dart";

class UnDepositedPaymentsRepositoryImpl extends UnDepositedPaymentsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final UnDepositedPaymentsApi _unDepositedPaymentsApi;
  late UnDepositedPaymentsDbDataSource _dbDataSource;

  UnDepositedPaymentsRepositoryImpl({
    required this.networkInfo,
    required UnDepositedPaymentsApi unDepositedPaymentsApi,
    UnDepositedPaymentsDbDataSource? dataSource,
  }) {
    _unDepositedPaymentsApi = unDepositedPaymentsApi;
    _dbDataSource = dataSource ??
        UnDepositedPaymentsDbDataSourceImpl(buildNumber: databaseSchemaVersion);
  }
  @override
  Future<Result<List<UnDepositedPaymentsEntity>>>
      fetchUnDepositedPayments() async {
    if (await networkInfo.isConnected() == false) {
      try {
        List<UnDepositedPaymentsDB> unDepositedPaymentsDb =
            _dbDataSource.fetchUnDepositedPayments();
        return Result.success(
            UnDepositedPaymentsEntityMapper.mapDbModelToEntity(
                unDepositedPaymentsDb));
      } catch (e) {
        return Result.apiFailure(e);
      }
    }
    try {
      UnDepositedPaymentsResponseModel response =
          await _unDepositedPaymentsApi.getUnDepositedPayments();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          //Save to database
          _dbDataSource.saveUnDepositedPayments(
              UnDepositedPaymentsEntityMapper.mapResModelToDbModel(
                  response.data?.unDepositedPaymentsList));
          return Result.success(mapUnDepositedPaymentsEntity(response.data));
        case APIStatus.failure:
          if (response.status != NetworkConstants.error) {
            // error from backend and ERROR from apigee
            //TODO: ask Ram about error handling
          }
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<UnDepositedPaymentsEntity> mapUnDepositedPaymentsEntity(
      UnDepositedPaymentsResponseData? unDepositedPaymentsResponseData) {
    return unDepositedPaymentsResponseData?.unDepositedPaymentsList
            ?.map((e) => UnDepositedPaymentsEntity(
                hpaNo: e.hpaNo,
                totalAmount: e.totalAmount,
                paymentMode: e.paymentMode,
                receiptNo: e.receiptNo,
                receiptAmount: e.receiptAmount,
                receiptDate: e.receiptDate,
                batchStatus: e.batchStatus,
                handOverStatus: e.handOverStatus))
            .toList() ??
        [];
  }
}
