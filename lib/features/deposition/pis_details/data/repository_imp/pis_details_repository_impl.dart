import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../domain/entities/pis_details_entity.dart";
import "../../domain/repositories/pis_details_repository.dart";
import "../datasource/remote/pis_details_api.dart";
import "../model/pis_details_request_model.dart";
import "../model/pis_details_response_model.dart";

class PISDetailsRepositoryImpl extends PISDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PISDetailsApi _pisDetailsApi;

  PISDetailsRepositoryImpl(
      {required this.networkInfo, PISDetailsApi? pisDetailsApi}) {
    _pisDetailsApi =
        pisDetailsApi ?? PISDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PISDetailsEntity>> fetchPISDetails(
      {required PISDetailsRequestModel pisDetailsRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      PISDetailsResponseModel response = await _pisDetailsApi.getPISDetails(
          payInSlipNo: pisDetailsRequestModel.payInSlipNo);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapPISDetailsEntity(response.pisDetailsData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  PISDetailsEntity mapPISDetailsEntity(PISData? pisDetailsData) {
    return PISDetailsEntity(
        placeOfDeposit: pisDetailsData?.placeOfDeposit,
        branchOfDeposit: pisDetailsData?.branch,
        pisCreationDate: pisDetailsData?.pisCreationDate,
        payInSlipNo: pisDetailsData?.payInSlipNo,
        imgSlip: pisDetailsData?.imgSlip,
        imgSlipName: pisDetailsData?.imgSlipName,
        totalAmount: pisDetailsData?.totalAmount,
        paymentMode: pisDetailsData?.paymentMode,
        status: pisDetailsData?.status,
        receiptDataEntity: pisDetailsData?.receiptDetails
            ?.map((e) => ReceiptDataEntity(
                accountType: e.accountType,
                receiptDate: e.receiptDate,
                customerName: e.customerName,
                branch: e.branch,
                receiptAmount: e.receiptAmount,
                receiptNo: e.receiptNo,
                hpaNo: e.hpaNo))
            .toList());
  }
}
