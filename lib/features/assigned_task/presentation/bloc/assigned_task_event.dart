part of "assigned_task_bloc.dart";

sealed class AssigendTaskEvent extends Equatable {}

final class GetAssignedTaskLeadEvent extends AssigendTaskEvent {
  GetAssignedTaskLeadEvent();

  @override
  List<Object?> get props => [];
}

final class GetLeadAddressesEvent extends AssigendTaskEvent {
  final ApplicationsViewModel? applicationsViewModel;

  GetLeadAddressesEvent({this.applicationsViewModel});

  @override
  List<Object?> get props => [applicationsViewModel];
}

final class verifyAssignedTaskCustomerAddressEvent extends AssigendTaskEvent {
  final List<RadioButtonModal>? addresses;
  final List<CustomerDetailModal>? allCustomerDetailModal;
  final CustomerDetailModal? customerDetailModal;
  final bool? isMandatoryCpv;
  final String? selectedAddress;
  final AddressesModal? selectedAddressModel;

  verifyAssignedTaskCustomerAddressEvent(
      {this.addresses,
      this.allCustomerDetailModal,
      this.customerDetailModal,
      this.isMandatoryCpv,
      this.selectedAddress,
      this.selectedAddressModel});

  @override
  List<Object?> get props => [
        addresses,
        allCustomerDetailModal,
        customerDetailModal,
        isMandatoryCpv,
        selectedAddress,
        selectedAddressModel
      ];
}
