import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/entities/verify_account_status_request_entity.dart";
import "../../domain/entities/verify_account_status_response_entity.dart";
import "../../domain/repository/bank_accounts_repository.dart";
import "../data_source/get_bank_accounts_api.dart";
import "../model/get_bank_accounts_response_model.dart";
import "../model/verify_account_status_request_model.dart";
import "../model/verify_account_status_response_model.dart";

class BankDetailsRepositoryImpl extends BankAccountsRepository {
  late final GetBankAccountsApi _getBankAccountsApi;
  final NetworkConnectivityInfo networkInfo;

  BankDetailsRepositoryImpl({
    required this.networkInfo,
    GetBankAccountsApi? getBankAccountsApi,
  }) {
    _getBankAccountsApi = getBankAccountsApi ??
        GetBankAccountsApi(
          CollectionNetworkClient().dio,
          //DioHelper.getDioClientMockoon(),
        );
  }

  @override
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountsData(
      String hpaNumber) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      GetBankAccountsResponseModel response =
          await _getBankAccountsApi.getBankAccounts(hpaNo: hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            List<SelectBankAccountEntity> accountList =
                _getBankAccountList(response.data);
            return Result.success(
                SelectBankAccountListEntity(accountList: accountList));
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<VerifyBankAccountStatusResponseEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestEntity requestEntity}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      VerifyAccountStatusResponseModel response =
          await _getBankAccountsApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity));
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          VerifyBankAccountStatusResponseEntity verifyBankAccountStatusEntity =
              VerifyBankAccountStatusResponseEntity();
          verifyBankAccountStatusEntity.accountName =
              response.data?.accountName;
          verifyBankAccountStatusEntity.accountNumber =
              response.data?.accountNumber;
          verifyBankAccountStatusEntity.statusAsPerSource =
              response.data?.statusAsPerSource;
          verifyBankAccountStatusEntity.score = response.data?.score;
          verifyBankAccountStatusEntity.result = response.data?.result;
          return Result.success(verifyBankAccountStatusEntity);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<SelectBankAccountEntity> _getBankAccountList(
      GetBankAccountsDataModel? getBankAccountsDataModel) {
    return getBankAccountsDataModel?.bankAccounts
            ?.map((accounts) => SelectBankAccountEntity(
                customerType: accounts.customerType ?? "",
                ifscCode: accounts.ifscCode ?? "",
                bankName: accounts.bankName ?? "",
                accountNumber: accounts.accountNumber ?? "",
                accountHolderName: accounts.accountHolderName ?? "",
                accountType: accounts.accountType ?? "",
                isRegistered: accounts.isRegistered ?? false,
                accountStatus: accounts.status ?? "",
                isNameMatched: accounts.isNameMatched ?? false))
            .toList() ??
        [];
  }
}
