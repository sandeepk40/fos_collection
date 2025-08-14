part of "assigned_task_bloc.dart";

sealed class HpaSearchState extends Equatable {}

enum AssigendTaskStatus {
  loading,
  taskLoader,
  initial,
  isOffline,
  success,
  failed,
  error,
  conductNowError,
  showCustomerData,
  addressVerified
}

final class AssigendTaskState extends HpaSearchState {
  final List<ApplicationsViewModel>? filteredLists;
  final AssigendTaskStatus? assigendTaskStatus;
  final List<CustomerDetailModal>? allCustomerDetailModal;
  final ReassignedAddressVerificationModal? reassignedAddressVerificationModal;
  bool? isOffline;
  final String? errMsg;

  AssigendTaskState({
    this.filteredLists,
    this.isOffline,
    this.reassignedAddressVerificationModal,
    this.allCustomerDetailModal,
    this.errMsg,
    this.assigendTaskStatus,
  });

  AssigendTaskState copyWith(
      {List<CustomerDetailModal>? allCustomerDetailModal,
      List<ApplicationsViewModel>? filteredLists,
      ReassignedAddressVerificationModal? reassignedAddressVerificationModal,
      AssigendTaskStatus? assigendTaskStatus,
      String? errMsg}) {
    return AssigendTaskState(
        reassignedAddressVerificationModal: reassignedAddressVerificationModal,
        filteredLists: filteredLists,
        assigendTaskStatus: assigendTaskStatus,
        allCustomerDetailModal: allCustomerDetailModal,
        errMsg: errMsg);
  }

  @override
  List<Object?> get props => [
        isOffline,
        filteredLists,
        reassignedAddressVerificationModal,
        allCustomerDetailModal,
        assigendTaskStatus,
        errMsg
      ];
}

class ReassignedAddressVerificationModal {
  final String selectedAddress;
  final String selectedAddressType;
  final CustomerDetailModal customerDetailModal;
  final String addresses;
  final String leadID;
  final String cpvId;
  final String applicationId;
  final String applicantId;
  ReassignedAddressVerificationModal(
      {required this.selectedAddress,
      required this.applicantId,
      required this.applicationId,
      required this.selectedAddressType,
      required this.cpvId,
      required this.customerDetailModal,
      required this.leadID,
      required this.addresses});
}
