import "package:fos_collection/features/payment/data/datasource/remote/payment_api.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../account_details/data/model/account_details_response_model.dart";
import "../../../record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:network/repository/models/result.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../../domain/repositories/payment_repository.dart";

class PaymentRepositoryImpl extends PaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late PaymentApi _paymentApi;
  late AccountDetailsApi _accountDetailsApi;

  PaymentRepositoryImpl(
      {required this.networkInfo,
      PaymentApi? paymentApi,
      AccountDetailsApi? accountDetailsApi}) {
    _paymentApi = paymentApi ??
        PaymentApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PaymentHpaSearchEntity>> searchHpaNumber(
      {String? hpaNumber}) async {
    // if (await networkInfo.isConnected() == false) {
    //   return Result.failure(ErrorResponse("", [noInternetConnection]));
    // }
    // try {
    //   AccountDetailsResponseModel response = await _accountDetailsApi
    //       .fetchAccountDetails(hpaNumber: hpaNumber ?? "");
    //   switch (checkResponseStatus(response.status.toLowerCase())) {
    //     case APIStatus.success:
    //       return Result.success(mapAccountDetailsEntity(
    //           response.accountData?.accountDetails?.first ??
    //               AccountDetailsData()));
    //     case APIStatus.failure:
    //       return Result.failure(response.errorResponse);
    //   }
    // } catch (e) {
    //   return Result.apiFailure(e);
    // }

    return Result.apiFailure(ErrorResponse("",[]));


  }

  // PaymentHpaSearchEntity mapAccountDetailsEntity(
  //     AccountDetailsData? accountData) {
  //   return PaymentHpaSearchEntity(
  //       accountName: "",
  //       loanAccountNumber: "",
  //       amount: "",
  //       dDate: "",
  //       ccReferred: null,
  //       caseType: null,
  //       riskRatingText: "",
  //       riskRatingColor: null);
  // }
}
