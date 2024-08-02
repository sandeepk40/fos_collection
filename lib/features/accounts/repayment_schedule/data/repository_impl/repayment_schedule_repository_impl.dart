import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../common/user/user_info_imports.dart";
import "../../domain/entities/repayment_schedule_entity.dart";
import "../../domain/entities/repayment_schedule_list_entity.dart";
import "../../domain/repositories/repayment_schedule_repository.dart";
import "../datasource/remote/repayment_schedule_api.dart";
import "../model/repayment_schedule_request_model.dart";
import "../model/repayment_schedule_response_model.dart";

class RepaymentScheduleRepositoryImpl extends RepaymentScheduleRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RepaymentScheduleApi _repaymentScheduleApi;

  RepaymentScheduleRepositoryImpl({
    required this.networkInfo,
    required RepaymentScheduleApi? repaymentScheduleApi,
  }) {
    _repaymentScheduleApi = repaymentScheduleApi ??
        RepaymentScheduleApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<RepaymentScheduleListEntity>> fetchRepaymentSchedule(
      {RepaymentScheduleRequestModel? repaymentScheduleRequestModel}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.success(RepaymentScheduleListEntity());
    }
    try {
      RepaymentScheduleResponseModel response =
          await _repaymentScheduleApi.fetchRepaymentSchedule(
              hpaNumber: repaymentScheduleRequestModel?.hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapRepaymentScheduleListEntity(response.repaymentSchedule ?? []));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  RepaymentScheduleListEntity mapRepaymentScheduleListEntity(
      List<RepaymentSchedule> repaymentScheduleData) {
    return RepaymentScheduleListEntity(
      repaymentScheduleEntity: repaymentScheduleData
          .map((repaymentSchedule) => RepaymentScheduleEntity(
              installmentAmount: repaymentSchedule.installmentAmount,
              installmentDate: repaymentSchedule.installmentDate,
              installmentNo: repaymentSchedule.installmentNo))
          .toList(),
    );
  }
}
