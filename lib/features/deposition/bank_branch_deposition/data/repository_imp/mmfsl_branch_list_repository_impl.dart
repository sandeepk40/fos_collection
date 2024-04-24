import "package:network/endpoints/common/error_response.dart";
import "package:network/networkmanager/dio_network_manager.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "package:network/repository/models/result.dart";

import "../datasource/remote/mmfsl_branch_list_api.dart";
import "../model/mmfsl_branch_response_model.dart";
import "../../domain/entities/mmfsl_branch_detail_entity.dart";
import "../../domain/repositories/mffsl_branch_list_repository.dart";

class MMFSLBranchListRepositoryImpl extends MMFSLBranchListRepository {
  final NetworkConnectivityInfo networkInfo;
  late final MmfslBranchListApi _mffslBranchListApi;

  MMFSLBranchListRepositoryImpl({
    required this.networkInfo,
    MmfslBranchListApi? mffslBranchListApi,
  }) {
    _mffslBranchListApi =
        mffslBranchListApi ?? MmfslBranchListApi(DioClient().dio);
  }

  @override
  Future<Result<List<MMFSLBranchDetailEntity>>> getMMFSLBranches() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      MMFSLBranchResponseModel responseModel =
          await _mffslBranchListApi.getMMFSLBranches();
      final listMMFSLBranchDetailEntity =
          _mapMMFSLBranches(responseModel.data?.branches);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(listMMFSLBranchDetailEntity);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<MMFSLBranchDetailEntity> _mapMMFSLBranches(List<MMFSLBranch>? result) {
    List<MMFSLBranchDetailEntity> listMMFSLBranchDetailEntity = [];
    result?.forEach((element) {
      listMMFSLBranchDetailEntity.add(
        MMFSLBranchDetailEntity(
          code: element.code,
          name: element.name,
        ),
      );
    });
    return listMMFSLBranchDetailEntity;
  }
}
