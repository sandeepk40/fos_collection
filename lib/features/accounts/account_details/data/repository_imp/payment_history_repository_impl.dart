import "package:database/collection/user/user_info_data_db_source_impl.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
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
  late UserInfoRepository userInfoRepository;

  PaymentHistoryRepositoryImpl(
      {required this.networkInfo,
        required PaymentHistoryApi? paymentHistoryApi,
        UserInfoRepository? userInfoRepository,
      required this.accountListingDbDataSource}) {
    _paymentHistoryApi =
        paymentHistoryApi ?? PaymentHistoryApi(CollectionNetworkClient().dio);
    this.userInfoRepository = userInfoRepository ?? UserInfoRepositoryImpl(
            userInfoDataDBSource:
                UserInfoDataDBSourceImpl(buildNumber: databaseSchemaVersion));
  }

  @override
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(_fetchOfflinePaymentHistory(hpaNumber ?? ""));
    }
    try {
      final UserInfoEntity userInfoEntity = await userInfoRepository.getUserInfo();
      PaymentHistoryResponseModel response = await _paymentHistoryApi
          .fetchPaymentHistory(hpaNumber: hpaNumber ?? "",agentBranchCode: userInfoEntity.branchCode ?? "");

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
            paymentHistoryData.paymentHistory?.first.mobileNo,
        currentNACHMandateStatus:
            (paymentHistoryData.currentNACHMandateStatus ?? false)
                ? kActive
                : kInActive,
        payments: paymentHistoryData.paymentHistory
            ?.map((e) => PaymentHistoryItemEntity(
                paymentId: e.paymentId,
                receiptNo: e.receiptNo,
                paymentDate: e.paymentDate,
                paymentMode: e.paymentMode,
                amount: e.amount,
                mobileNo: e.mobileNo,
                denominationList: e.denominationList,
                ifscCode: e.ifscCode,
                instrumentDate: e.instrumentDate,
                instrumentNo: e.instrumentNo,
                transactionDetails: e.transactionDetails
        )).toList(),
      branch: paymentHistoryData.branch,
      principalPlaceForBusiness: paymentHistoryData.principalPlaceForBusiness,
      mahindraFinanceBranchAddress: paymentHistoryData.mahindraFinanceBranchAddress,
      gstinnumber: paymentHistoryData.gstinnumber,
      state: paymentHistoryData.state,
      hpaNo: paymentHistoryData.hpaNo,
    );
  }

  PaymentHistoryEntity _fetchOfflinePaymentHistory(String hpaNumber) {
    Map<String, String?>? query = {};
    List<AllocatedAccountDB> paymentHistoryData = accountListingDbDataSource
        .fetchAccountListing(0, AllocatedAccountsConstants.kPageSize, query,
            searchText: hpaNumber);
    if (paymentHistoryData.isNotEmpty) {
      return PaymentHistoryEntity(
          lastReceiptIssuedMobileNo:
              paymentHistoryData.first.paymentHistoryDBList.first.mobileNo,
          currentNACHMandateStatus: paymentHistoryData.first.nachActive ?? false
              ? kActive
              : kInActive,
          payments: paymentHistoryData.first.paymentHistoryDBList
              .map((e) => PaymentHistoryItemEntity(
                  receiptNo: e.receiptNo,
                  paymentDate: e.paymentDate,
                  paymentMode: e.paymentMode,
                  amount: e.amount,
                  mobileNo: e.mobileNo))
              .toList());
    }
    return PaymentHistoryEntity();
  }
}
