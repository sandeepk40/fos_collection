import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:flutter/cupertino.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../datasource/remote/payment_history_api.dart";
import "../model/payment_history_response_model.dart";
import "../../domain/repositories/payment_history_repository.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

class PaymentHistoryRepositoryImpl extends PaymentHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PaymentHistoryApi _paymentHistoryApi;
  final AllocatedAccountsDbDataSource accountListingDbDataSource;
  late UserAccountDatabaseConnector? userInfoDataDBSource;
  PaymentHistoryRepositoryImpl(
      {required this.networkInfo,
      this.userInfoDataDBSource,
      required PaymentHistoryApi? paymentHistoryApi,
      required this.accountListingDbDataSource}) {
    _paymentHistoryApi =
        paymentHistoryApi ?? PaymentHistoryApi(CollectionNetworkClient().dio);
    userInfoDataDBSource = userInfoDataDBSource ??
        UserAccountDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {String? hpaNumber, String? branchCode}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.success(_fetchOfflinePaymentHistory(hpaNumber ?? ""));
    }
    try {
      PaymentHistoryResponseModel response =
          await _paymentHistoryApi.fetchPaymentHistory(
              hpaNumber: hpaNumber ?? "", agentBranchCode: branchCode ?? "");

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(_mapPaymentHistoryEntity(
              response.paymentHistoryData?.first ?? PaymentHistoryData()));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  PaymentHistoryEntity _mapPaymentHistoryEntity(
      PaymentHistoryData paymentHistoryData) {
    return PaymentHistoryEntity(
        lastReceiptIssuedMobileNo:
            paymentHistoryData.paymentHistory?.isNotEmpty ?? false
                ? paymentHistoryData.paymentHistory?.first.mobileNo
                : "",
        currentNACHMandateStatus:
            paymentHistoryData.currentNACHMandateStatus ?? "",
        nachCurrentStatusTypes:
            getNachType(paymentHistoryData.currentNACHMandateStatus ?? ""),
        payments: paymentHistoryData.paymentHistory
            ?.map((e) => PaymentHistoryItemEntity(
                paymentId: e.paymentId,
                receiptNo: e.receiptNo,
                paymentDate: e.paymentDate,
                paymentMode: e.paymentMode,
                isReceiptPrintable: e.isReceiptPrintable,
                amount: e.amount,
                mobileNo: e.mobileNo,
                denominationList: e.denominationList,
                ifscCode: e.ifscCode,
                instrumentDate: e.instrumentDate,
                instrumentNo: e.instrumentNo,
                transactionDetails: e.transactionDetails,
                status: e.status,
                hasError: e.hasError))
            .toList(),
        branch: paymentHistoryData.branch,
        principalPlaceForBusiness: paymentHistoryData.principalPlaceForBusiness,
        mahindraFinanceBranchAddress:
            paymentHistoryData.mahindraFinanceBranchAddress,
        gstinnumber: paymentHistoryData.gstinnumber,
        state: paymentHistoryData.state,
        hpaNo: paymentHistoryData.hpaNo,
        accountNumber: paymentHistoryData.accountNumber,
        accountHolderName: paymentHistoryData.accountHolderName,
        ifscCode: paymentHistoryData.ifscCode);
  }

  NachCurrentStatusTypes getNachType(String currentNACHMandateStatus) {
    NachCurrentStatusTypes nachCurrentStatusTypes = NachCurrentStatusTypes.none;
    if (currentNACHMandateStatus.isNotEmpty) {
      switch (currentNACHMandateStatus.capitalizeWithLowercase()) {
        case kActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.active;
          break;
        case kInActive:
          nachCurrentStatusTypes = NachCurrentStatusTypes.inActive;
          break;
        case kDeclined:
          nachCurrentStatusTypes = NachCurrentStatusTypes.declined;
          break;
        case kPending:
          nachCurrentStatusTypes = NachCurrentStatusTypes.pending;
          break;
        case kRejected:
          nachCurrentStatusTypes = NachCurrentStatusTypes.rejected;
          break;
      }
    }
    return nachCurrentStatusTypes;
  }

  PaymentHistoryEntity _fetchOfflinePaymentHistory(String hpaNumber) {
    Map<String, String?>? query = {};
    List<AllocatedAccountDB> paymentHistoryData = accountListingDbDataSource
        .fetchAccountListing(0, AllocatedAccountsConstants.kPageSize, query,
            searchText: hpaNumber);
    if (paymentHistoryData.isNotEmpty) {
      return PaymentHistoryEntity(
        lastReceiptIssuedMobileNo: paymentHistoryData
            .first.paymentHistoryDataDB?.paymentHistory.first.mobileNo,
        currentNACHMandateStatus:
            paymentHistoryData.first.nachActive ?? false ? kActive : kInActive,
        payments: paymentHistoryData.first.paymentHistoryDataDB?.paymentHistory
            .map((e) => PaymentHistoryItemEntity(
                  paymentId: e.paymentId,
                  receiptNo: e.receiptNo,
                  paymentDate: e.paymentDate,
                  paymentMode: e.paymentMode,
                  amount: e.amount,
                  mobileNo: e.mobileNo,
                  ifscCode: e.ifscCode,
                  instrumentDate: e.instrumentNo,
                  instrumentNo: e.instrumentNo,
                  isReceiptPrintable: e.isReceiptPrintable,
                  status: e.status,
                  hasError: e.hasError,
                  denominationList: e.denominationList
                      .map((e) => DenominationEntity(
                            e.denominationValue ?? "",
                            e.quantity ?? 0,
                            e.total ?? 0.0,
                          ))
                      .toList(),
                  transactionDetails: e.transactionDetails
                      .map((e) => TransactionType(
                            e.transactionType ?? "",
                            e.transactionAmount ?? 0.0,
                            e.insurance,
                          ))
                      .toList(),
                ))
            .toList(),
        branch: paymentHistoryData.first.paymentHistoryDataDB?.branch,
        principalPlaceForBusiness: paymentHistoryData
            .first.paymentHistoryDataDB?.principalPlaceForBusiness,
        mahindraFinanceBranchAddress: paymentHistoryData
            .first.paymentHistoryDataDB?.mahindraFinanceBranchAddress,
        gstinnumber: paymentHistoryData.first.paymentHistoryDataDB?.gstinnumber,
        state: paymentHistoryData.first.paymentHistoryDataDB?.state,
        hpaNo: paymentHistoryData.first.paymentHistoryDataDB?.hpaNo,
      );
    }
    return PaymentHistoryEntity();
  }
}
