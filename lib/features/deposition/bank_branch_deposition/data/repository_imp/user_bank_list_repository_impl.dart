import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "package:network/repository/models/result.dart";
import "../../domain/entities/mapped_bank_detail_entity.dart";
import "../../domain/repositories/user_bank_list_repository.dart";
import "../datasource/remote/user_bank_list_api.dart";
import "../model/user_mapped_bank_response_model.dart";

class UserBankListRepositoryImpl extends UserBankListRepository {
  final NetworkConnectivityInfo networkInfo;
  late final UserBankListApi _userBankListApi;

  UserBankListRepositoryImpl({
    required this.networkInfo,
    UserBankListApi? userBankListApi,
  }) {
    _userBankListApi =
        userBankListApi ?? UserBankListApi(CollectionNetworkClient().dio);
  }
  @override
  Future<Result<List<MappedBankDetailEntity>>> getBankListMappedToUser(
      {required String branchCode}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      UserMappedBankResponseModel responseModel = await _userBankListApi
          .getBankListMappedToUser(branchCode: branchCode);
      final listMappedBaknDetails = _mapUserMappedBankDetails(responseModel);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(listMappedBaknDetails);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<MappedBankDetailEntity> _mapUserMappedBankDetails(
      UserMappedBankResponseModel result) {
    List<MappedBankDetailEntity> listMappedBankDetailsEntity = [];
    result.data?.forEach((element) {
      listMappedBankDetailsEntity.add(MappedBankDetailEntity(
        branchKey: element.branchKey,
        branchName: element.branchName,
        tcCode: element.tcCode,
      ));
    });
    return listMappedBankDetailsEntity;
  }
}
