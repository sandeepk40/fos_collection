import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../network/network_service.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "package:network/repository/models/result.dart";
import "../../domain/entities/linked_loan_request_entity.dart";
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
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<LinkedLoanDataEntity>> fetchLinkedLoans(
      LinkedLoanRequestEntity linkedLoanRequestEntity) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      LinkedLoanResponseModel responseModel =
          await _linkedLoanApi.fetchLinkedLoans(
        linkedLoanRequestEntity.clusterId,
        hpaNumber: linkedLoanRequestEntity.hpaNo,
        pageSize: linkedLoanRequestEntity.pageSize,
        pageNumber: linkedLoanRequestEntity.pageNumber,
        searchText: linkedLoanRequestEntity.searchText,
        businessLines: linkedLoanRequestEntity.businessLine,
        contractStatus: linkedLoanRequestEntity.contactStatus,
        executiveSapCodes: linkedLoanRequestEntity.executiveSapCode,
      );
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
        totalNoOfAccountsToDisplay: dataModel?.totalCount,
        totalNoOfAccounts: dataModel?.totalNoOfAccounts,
        customerName: dataModel?.customerName,
        linkedLoans: dataModel?.linkedLoans
            .map(
              (e) => LinkedLoanItemEntity(
                accountName: e.firstName.toString().isNotEmpty
                    ? (e.firstName.toString().trim() +
                        CommonUtils.appendLeadingSpace(
                            (e.middleName?.trim() ?? "")) +
                        CommonUtils.appendLeadingSpace(
                            e.lastName?.trim() ?? ""))
                    : e.entityName ?? "",
                amount:
                    CommonUtils.formatAmountWithCommas(e.overdueDemand ?? 0),
                currentDemand:
                    CommonUtils.formatAmountWithCommas(e.currentDemand ?? 0),
                dDate: (e.contractStatus ==
                        LinkedLoanContractStatus.disposalLoss.value)
                    ? e.disposalLossDate ?? ""
                    : e.contractStatus == LinkedLoanContractStatus.badDebt.value
                        ? e.badDebtDate ?? ""
                        : e.dueDate ?? "",
                openingDPD: e.openingDPD,
                currentDPD: e.currentDPD,
                aic: CommonUtils.formatAmountWithCommas(e.aic ?? 0),
                currentAgeing: e.currentAgeing.toString(),
                openingAgeing: e.openingAgeing.toString(),
                allocationUser: e.allocationUser,
                contractStatusType:
                    LinkedLoanContractStatus.type(e.contractStatus ?? ""),
                contractStatus: e.contractStatus,
                dispositionAlert: DispositionAlertEntity(
                  dispositionAlertDate: DateTimeHelper.changeDateFormat(
                      e.dispositionAlert?.dispositionAlertDate),
                  actionCode: e.dispositionAlert?.actionCode,
                  disposition: e.dispositionAlert?.disposition,
                  subDisposition: e.dispositionAlert?.subDisposition,
                ),
                nonDispositionAlert: NonDispositionAlertEntity(
                  legalInitiated: e.nonDispositionAlert?.legalInitiated,
                  legalInitiatedDate: DateTimeHelper.changeDateFormat(
                      e.nonDispositionAlert?.legalInitiatedDate),
                  paymentAmount: e.nonDispositionAlert?.paymentAmount,
                  paymentDate: DateTimeHelper.changeDateFormat(
                      e.nonDispositionAlert?.paymentDate),
                  repossessionDate: DateTimeHelper.changeDateFormat(
                      e.nonDispositionAlert?.repossessionDate),
                  repossessionStatus: e.nonDispositionAlert?.repossessionStatus,
                ),
                executiveContactNumber: e.executiveContactNumber,
                executiveName: e.executiveName,
                hpaNo: e.hpaNo,
                lineOfBusiness: e.lineOfBusiness,
                updatesCount: e.updatesCount,
                allocatedUser: e.allocatedUser,
                isAllocatedToMyReportee: e.isAllocatedToMyReportee,
              ),
            )
            .toList(),
        contactNumberList: dataModel?.contactNumberList
            ?.map((e) => ContactNumberEntity(
                id: e.primaryBorrowerContactNumberId,
                type: e.primaryBorrowerContactNumberType,
                phoneNumber: e.contactNumber,
                isInvalidContactNumber: e.isInvalidContactNumber,
                isMobileNo: e.isMobileNo,
                isMainContact: e.isMainContact))
            .toList(),
        contactAddressList: dataModel?.contactAddressList
            ?.map((e) => ContactAddressEntity(
                city: e.city,
                addressLine1: e.addressLine1,
                addressLine2: e.addressLine2,
                addressLine3: e.addressLine3,
                state: e.state,
                type: e.primaryBorrowerAddressType,
                isMainContact: e.mainContact,
                isAddressValid: !(e.invalidAddress ?? false)))
            .toList());
    return linkedLoanEntity;
  }
}
