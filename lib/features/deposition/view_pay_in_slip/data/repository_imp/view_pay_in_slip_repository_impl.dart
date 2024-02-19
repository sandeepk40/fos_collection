import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/view_pay_in_slip_entity.dart";
import "../../domain/repositories/view_pay_in_slip_repository.dart";
import "../datasource/remote/view_pay_in_slip_api.dart";
import "../model/view_pay_in_slip_resp_model.dart";

class ViewPayInSlipRepositoryImpl extends ViewPayInSlipRepository {
  late final NetworkConnectivityInfo _networkInfo;
  late final ViewPayInSlipApi _viewPayInSlipApi;

  ViewPayInSlipRepositoryImpl({
    NetworkConnectivityInfo? networkInfo,
    ViewPayInSlipApi? viewPayInSlipApi,
  }) {
    _viewPayInSlipApi =
        viewPayInSlipApi ?? ViewPayInSlipApi(CollectionNetworkClient().dio);
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
  }

  @override
  Future<Result<ViewPayInSlipDataEntity>> fetchViewPayInSlips() async {
    if (await _networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ViewPayInSlipRespModel response =
          await _viewPayInSlipApi.fetchViewPayInSlips();

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<ViewPayInSlipEntity> viewPayInSlips =
              mapViewPayInSlipEntity(response.data?.viewPayInSlips ?? []);
          return Result.success(ViewPayInSlipDataEntity(viewPayInSlips));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<ViewPayInSlipEntity> mapViewPayInSlipEntity(
      List<ViewPayInSlipModel> viewPayInSlips) {
    return viewPayInSlips
        .map(
          (viewPayInSlip) => ViewPayInSlipEntity(
            payInSlipNo: viewPayInSlip.payInSlipNo,
            status: viewPayInSlip.status.capitalizeWithLowercase(),
            statusType: CommonUtils.getViewPayInSlipType(
                viewPayInSlip.status.capitalizeWithLowercase()),
            statusColor: CommonUtils.getViewPayInSlipType(
                    viewPayInSlip.status.capitalizeWithLowercase())
                .color,
            totalAmount: viewPayInSlip.totalAmount ?? 0.0,
            pisCreationDate: DateTimeHelper.changeDateFormatPaymentHistory(
                viewPayInSlip.pisCreationDate ?? ""),
            pisUpdatedDate: DateTimeHelper.changeDateFormatPaymentHistory(
                viewPayInSlip.pisUpdatedDate ?? ""),
            placeOfDeposit: viewPayInSlip.placeOfDeposit ?? "",
            listPayInSlipBankDetailEntity: viewPayInSlip.payInSlipBankDetails
                ?.map(
                  (e) => PayInSlipBankDetailEntity(
                    tcCode: e.tcCode,
                    branchName: e.branchName,
                    branchCode: e.branchCode,
                  ),
                )
                .toList(),
            reason: viewPayInSlip.reason ?? "",
          ),
        )
        .toList();
  }
}
