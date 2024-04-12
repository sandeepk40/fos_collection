import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/linked_loan_repository.dart";
import "../datasource/remote/linked_loan_api.dart";
import "../model/linked_loan_response_model.dart";

class LinkedLoanRepositoryImpl extends LinkedLoanRepository {
  final NetworkConnectivityInfo networkInfo;
  late final LinkedLoanApi _linkedLoanApi;

  LinkedLoanRepositoryImpl({
    required this.networkInfo,
    LinkedLoanApi? linkedLoanApi,
  }) {
    _linkedLoanApi = linkedLoanApi ??
        LinkedLoanApi(
          DioHelper.getDioClientMockoon(),
          // CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<LinkedLoanDataEntity>> fetchLinkedLoans(
      String clusterId, String hpaNo) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      LinkedLoanResponseModel responseModel =
          await _linkedLoanApi.fetchLinkedLoans(clusterId, hpaNo);
      final linkedLoanEntity = _mapLinkedLoans(responseModel.data);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(linkedLoanEntity);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  LinkedLoanDataEntity _mapLinkedLoans(LinkedLoanDataModel? dataModel) {
    LinkedLoanDataEntity linkedLoanEntity = LinkedLoanDataEntity(
        totalNoOfAccounts: dataModel?.totalNoOfAccounts,
        customerName: dataModel?.customerName,
        linkedLoans: dataModel?.linkedLoans
            .map(
              (e) => LinkedLoanItemEntity(
                allocationUser: e.allocationUser,
                contractStatus: e.contractStatus,
                dispositionAlert: e.dispositionAlert,
                dispositionAlertDate: e.dispositionAlertDate,
                executiveContactNumber: e.executiveContactNumber,
                executiveFirstName: e.executiveFirstName,
                executiveLastName: e.executiveLastName,
                hpaNo: e.hpaNo,
                lineOfBusiness: e.lineOfBusiness,
                updatesCount: e.updatesCount,
              ),
            )
            .toList(),
        contactNumerList: dataModel?.contactNumberList
            ?.map((e) => ContactNumberEntity(
                id: e.primaryBorrowerContactNumberId,
                type: e.primaryBorrowerContactNumberType,
                phoneNumber: e.contactNumber,
                isInvalidContactNumber: e.isInvalidContactNumber,
                isMobileNo: e.isMobileNo,
                isMainContact: e.isMainContact))
            .toList());
    return linkedLoanEntity;
  }
}
