import "dart:async";
import "package:bloc/bloc.dart";
import "package:dls/assets/network_call_constants.dart";
import "package:dls/assets/string_constants.dart";
import "package:dls/widgets/bottom_sheet/address_verification_bottom_sheet_widget.dart";
import "package:dls/widgets/cards/applications_leads_list_card_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:equatable/equatable.dart";
import "package:intl/intl.dart";
import "package:network/endpoints/leads/models/address_verification_resp.dart";
import "package:network/endpoints/leads/models/cpv_req.dart";
import "package:network/networkmanager/dio_network_manager.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/user_session_info.dart";
import "../../data/datasource/applications_api.dart";
import "../../data/model/application_list_resp.dart";
import "../../data/model/assigned_task_cpv_resp.dart";
import "../../data/repository/assigned_task_repository.dart";
import "../../data/repository/assigned_task_repository_impl.dart";
part "assigned_task_event.dart";
part "assigned_task_state.dart";

class AssigendTaskBloc extends Bloc<AssigendTaskEvent, AssigendTaskState> {
  late AssignedTaskRepository _assignedTaskRepository;
  List<ApplicationsViewModel> filteredLists = [];
  late NetworkConnectivityInfo connectivityInfo;
  late ApplicationsViewModel? selectedLead;

  AssigendTaskBloc({
    NetworkConnectivityInfo? connectivityInfo,
    AssignedTaskRepository? assignedTaskRepository,
  }) : super(
            AssigendTaskState(assigendTaskStatus: AssigendTaskStatus.initial)) {
    _assignedTaskRepository = assignedTaskRepository ??
        AssignedTaskRepositoryImpl(ApplicationsApi(DioClient().dio));
    this.connectivityInfo = connectivityInfo ?? NetworkConnectivityInfo();

    on<GetAssignedTaskLeadEvent>(_getAssignedTaskLeads);
    on<GetLeadAddressesEvent>(getSelectedLeadAddresses);
    on<verifyAssignedTaskCustomerAddressEvent>(
        _verifyAssignedTaskCustomerAddress);
  }

  Future<bool> getNetworkStatus() async {
    return connectivityInfo.isInternetAvailable();
  }

  void processFetchLeads({required List<ApplicationsTaskDetails>? lead}) {
    filteredLists = lead
            ?.map((lead) => ApplicationsViewModel(
                leadId: lead.leadId,
                firstName: lead.firstName,
                requestedLoanAmount: lead.requestedLoanAmount.toString(),
                contractType: lead.contractType,
                assetName: lead.assetCode,
                middleName: lead.middleName,
                lastName: lead.lastName,
                mobileNumber: lead.mobileNumber,
                constitution: lead.constitution,
                email: lead.email,
                userid: lead.userid,
                applicantId: lead.applicantId,
                verticalCode: lead.vertical,
                branch: lead.branch,
                leadStatus: lead.leadStatus,
                leadApplicationsID: lead.applicationId,
                applicationId: lead.applicationId,
                applicationStatus: lead.applicationStatus,
                applicationCreatedOn:
                    _formatTimeStampToCreatedOnDate(lead.createdAt ?? 0),
                fiIndicatorStatus: lead.fiIndicator,
                leadSourceType: lead.leadSource,
                createdAt: _formatTimeStampToCreatedOnDate(lead.createdAt ?? 0),
                updatedAt: _formatTimeStampToCreatedOnDate(lead.updatedAt ?? 0),
                contractTypeCode: lead.contractCode,
                existingContractNo: lead.existingContractNo,
                createdOn: _formatTimeStampToCreatedOnDate(lead.createdAt ?? 0),
                assigned: lead.assigned,
                dealerName: lead.assetCode))
            .toList() ??
        [];
  }

  String _formatTimeStampToCreatedOnDate(int createdAt) {
    int timeStamp = createdAt * 1000;
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeStamp);
    String formattedDate = DateFormat("dd MMM yy").format(dateTime);
    return formattedDate;
  }

  FutureOr<void> _getAssignedTaskLeads(
      GetAssignedTaskLeadEvent event, Emitter<AssigendTaskState> emit) async {
    if (connectivityInfo.isInternetAvailable() == false) {
      emit(state.copyWith(
        errMsg: kOfflineErrMsg,
        assigendTaskStatus: AssigendTaskStatus.isOffline,
      ));
      return;
    }

    emit(state.copyWith(
      assigendTaskStatus: AssigendTaskStatus.loading,
    ));

    final Result<ApplicationsListResp> result =
        await _assignedTaskRepository.fetchApplicationsLists();

    if (result is Success<ApplicationsListResp>) {
      processFetchLeads(lead: result.data.lead);
      emit(state.copyWith(
          filteredLists: filteredLists,
          assigendTaskStatus: AssigendTaskStatus.success));
    } else if (result is Fail<ApplicationsListResp>) {
      emit(state.copyWith(
          errMsg: result.errorMessage,
          assigendTaskStatus: AssigendTaskStatus.failed));
    }
  }

  Future<void> getSelectedLeadAddresses(
      GetLeadAddressesEvent event, Emitter<AssigendTaskState> emit) async {
    emit(state.copyWith(assigendTaskStatus: AssigendTaskStatus.taskLoader));
    selectedLead = event.applicationsViewModel;
    Result<List<AssignedTaskCPVDetails>?> result =
        await _assignedTaskRepository.fetchAssignedTaskForSelectedLead(
            event.applicationsViewModel?.applicationId ?? "");
    if (result is Success<List<AssignedTaskCPVDetails>?>) {
      final assignedData = result.data ?? [];
      List<CustomerDetailModal> allCustomerDetailModal = [];
      if (assignedData.isNotEmpty) {
        for (final AssignedTaskCPVDetails cpvData in result.data ?? []) {
          allCustomerDetailModal.add(CustomerDetailModal(
              customerId: cpvData.customerId ?? "",
              firstName: cpvData.firstName ?? "",
              middleName: cpvData.middleName ?? "",
              lastName: cpvData.lastName ?? "",
              mobileNumber: cpvData.mobileNumber ?? "",
              customerType: CustomerType.getCustomerTypeFromString(
                  cpvData.customerType ?? ""),
              addresses: cpvData.addresses?.map((address) {
                    return AddressesModal(
                        addressType: address.addressType ?? "",
                        addressLine1: address.addressLine1 ?? "",
                        addressLine2: address.addressLine2 ?? "",
                        addressLine3: address.addressLine3 ?? "",
                        pincode: address.pincode ?? "",
                        city: address.city ?? "delhi",
                        taluka: address.taluka ?? "delhi",
                        district: address.district ?? "delhi",
                        state: address.state ?? "delhi",
                        cpvStatus: address.cpvStatus ?? "",
                        cpvId: address.cpvId,
                        assignerRemark: address.assignerRemark ?? "",
                        assignerName: address.assignerName ?? "",
                        assignerContact: address.assignerMobileNumber ?? "",
                        assigneeName: address.assigneeName ?? "",
                        assigneeMobileNumber:
                            address.assigneeMobileNumber ?? "");
                  }).toList() ??
                  []));
          emit(state.copyWith(
            allCustomerDetailModal: allCustomerDetailModal,
            filteredLists: filteredLists,
            assigendTaskStatus: AssigendTaskStatus.showCustomerData,
          ));
        }
      } else {
        emit(state.copyWith(assigendTaskStatus: AssigendTaskStatus.error));
      }
    }
  }

  FutureOr<void> _verifyAssignedTaskCustomerAddress(
      verifyAssignedTaskCustomerAddressEvent event,
      Emitter<AssigendTaskState> emit) async {
    AddressesModal addressesModal =
        event.customerDetailModal?.addresses.where((element) {
              return element.addressType ==
                  event.selectedAddress
                      ?.replaceAll(StringConstants.kAddress, " ")
                      .trim();
            }).first ??
            AddressesModal();

    CpvReqModel data = CpvReqModel(
      assignedTo: UserSessionInfo().userInfoEntity.empCode ?? "",
      createdBy: selectedLead?.userid ?? "",
      entityType: event.customerDetailModal?.salutation ?? "",
      name: event.customerDetailModal?.fullName ?? "",
      mobileNumber: event.customerDetailModal?.mobileNumber ?? "",
      assignerRemarks: addressesModal.assignerRemark,
      assignerName: addressesModal.assignerName,
      assignerContact: addressesModal.assignerContact,
      assigneeName: addressesModal.assigneeName,
      assigneeContact: addressesModal.assigneeMobileNumber,
      isMandatory: false,
      verificationAddress: VerificationAddressReq(
        addressLine1: addressesModal.addressLine1,
        addressLine2: addressesModal.addressLine2,
        addressLine3: addressesModal.addressLine3,
        addressType: addressesModal.addressType,
        city: addressesModal.city,
        district: addressesModal.district,
        pincode: addressesModal.pincode,
        state: addressesModal.state,
        taluk: addressesModal.taluka,
      ),
    );

    Result<AddressVerificationResp> response =
        await _assignedTaskRepository.verifyAssignedTaskCustomerAddress(
            customerId: event.customerDetailModal?.customerId ?? "",
            data: data);
    if (response is Success<AddressVerificationResp>) {
      emit(state.copyWith(
        reassignedAddressVerificationModal: ReassignedAddressVerificationModal(
            applicantId: selectedLead?.applicantId ?? "",
            applicationId: selectedLead?.applicationId ?? "",
            leadID: selectedLead?.leadId ?? "",
            selectedAddressType: addressesModal.addressType,
            addresses: event.addresses
                    ?.firstWhere((element) =>
                        element.selectOptions
                            ?.replaceAll("Address", "")
                            .trim() ==
                        event.selectedAddress
                            ?.replaceAll("Address", "")
                            .trim()) //Trimmed selectedOption to remove Address text if present
                    .selectOptionsSubtitle ??
                "",
            customerDetailModal:
                event.customerDetailModal ?? CustomerDetailModal(),
            selectedAddress: addressesModal.formatAddress(),
            cpvId: event.selectedAddressModel?.cpvId ?? ""),
        filteredLists: filteredLists,
        assigendTaskStatus: AssigendTaskStatus.addressVerified,
      ));
    } else if (response is Fail<AddressVerificationResp>) {
      emit(state.copyWith(
          errMsg: response.errorMessage,
          assigendTaskStatus: AssigendTaskStatus.conductNowError));
    } else {
      emit(state.copyWith(
          errMsg: "Technical Error",
          assigendTaskStatus: AssigendTaskStatus.conductNowError));
    }
  }
}
