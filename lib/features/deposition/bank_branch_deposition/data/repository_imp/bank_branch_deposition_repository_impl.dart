import "package:network/endpoints/common/error_response.dart";
import "package:network/networkmanager/dio_network_manager.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/bank_branch_deposition_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/entities/mapped_bank_detail_entity.dart";
import "../../domain/entities/mmfsl_branch_detail_entity.dart";
import "../../domain/repositories/bank_branch_deposition_repository.dart";
import "../datasource/remote/bank_branch_deposition_api.dart";
import "../model/bank_branch_deposition_response_model.dart";
import "../model/mmfsl_branch_response_model.dart";
import "../model/user_mapped_bank_response_model.dart";

class BankBranchDepositionRepositoryImpl
    extends BankBranchDepositionRepository {
  final NetworkConnectivityInfo networkInfo;
  late final BankBranchDepositionApi _bankBranchDepositionApi;
  late final BankBranchDepositionApi _bankBranchDepositionBusinessApi;

  BankBranchDepositionRepositoryImpl({
    required this.networkInfo,
    BankBranchDepositionApi? bankBranchDepositionApi,
    BankBranchDepositionApi? bankBranchDepositionBusinessApi,
  }) {
    _bankBranchDepositionApi = bankBranchDepositionApi ??
        BankBranchDepositionApi(CollectionNetworkClient().dio);

    _bankBranchDepositionBusinessApi = bankBranchDepositionBusinessApi ??
        BankBranchDepositionApi(DioClient().dio);
  }

  @override
  Future<Result<BankBranchDepositionResponseModel>> submitBankBranchDeposition(
      BankBranchDepositionEntity bankBranchDepositionEntity) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      Map<String, dynamic> jsonRequest =
          bankBranchDepositionEntity.getRequestModel().toJson();
      BankBranchDepositionResponseModel responseModel =
          await _bankBranchDepositionApi.submitBankBranchDeposition(
              requestValues: jsonRequest
                ..removeWhere(
                  (key, value) => value == null,
                ));

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<List<MappedBankDetailEntity>>> getBankListMappedToUser() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      UserMappedBankResponseModel responseModel =
          await _bankBranchDepositionApi.getBankListMappedToUser();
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

  @override
  Future<Result<List<MMFSLBranchDetailEntity>>> getMMFSLBranches() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      MMFSLBranchResponseModel responseModel =
          await _bankBranchDepositionBusinessApi.getMMFSLBranches();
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
