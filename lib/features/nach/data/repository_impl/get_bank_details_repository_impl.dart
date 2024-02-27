import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/select_bank_account_entity.dart";
import "../../domain/repository/get_bank_details_repository.dart";
import "../data_source/get_bank_details_api.dart";
import "../model/get_bank_details_request_model.dart";
import "../model/get_bank_details_response_model.dart";

class GetBankDetailsRepositoryImpl extends GetBankDetailsRepository {
  late final GetBankDetailsApi _getBankDetailsApi;
  final NetworkConnectivityInfo networkInfo;

  GetBankDetailsRepositoryImpl({
    required this.networkInfo,
    GetBankDetailsApi? getBankDetailsApi,
  }) {
    _getBankDetailsApi = getBankDetailsApi ??
        GetBankDetailsApi(
          // CollectionNetworkClient().dio,
          DioHelper.getDioClientMockoon(),
        );
  }

  @override
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountDetailsData(
      GetBankDetailsRequestModel requestModel) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      GetBankDetailsResponseModel response =
          await _getBankDetailsApi.getBankDetails(requestModel: requestModel);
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

  List<SelectBankAccountEntity> _getBankAccountList(
      GetBankDetailsDataModel? getBankDetailsDataModel) {
    return getBankDetailsDataModel?.bankAccounts
            ?.map((accounts) => SelectBankAccountEntity(
                customerType: accounts.customerType ?? "",
                ifscCode: accounts.ifscCode ?? "",
                bankName: accounts.bankName ?? "",
                accountNumber: accounts.accountNumber ?? 0,
                accountHolderName: accounts.accountHolderName ?? "",
                accountType: accounts.accountType ?? "",
                isRegistered: accounts.isRegistered ?? false,
                accountStatus: accounts.status ?? "",
                isNameMatched: accounts.isNameMatched ?? false))
            .toList() ??
        [];
  }
}
