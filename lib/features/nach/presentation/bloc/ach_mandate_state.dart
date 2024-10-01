import "package:equatable/equatable.dart";

import "../../../../core/entity/contact_number_entity.dart";

enum ACHMandateStatus {
  initial,
  success,
  loading,
  failure,
  eMandateSuccess,
  eMandateFailure,
  none,
}

final class ACHMandateState extends Equatable {
  final ACHMandateStatus status;
  final List<String> achMandateList;
  final String selectedAchValue;
  final String selectedContactNumber;
  final String errorMessage;
  final bool isUPIValid;
  final String eMandateStatus;
  final List<ContactNumberEntity>? listContactNumber;
  final String loanAccountNumber;
  final String bankAccountNumber;
  final bool showLoader;

  ACHMandateState(
      {this.achMandateList = const [],
      this.status = ACHMandateStatus.none,
      this.selectedAchValue = "",
      this.selectedContactNumber = "",
      this.errorMessage = "",
      this.isUPIValid = false,
      this.listContactNumber = const [],
      this.eMandateStatus = "",
      this.loanAccountNumber = "",
      this.showLoader = false,
      this.bankAccountNumber = ""});

  ACHMandateState copyWith(
      {ACHMandateStatus? status,
      List<String>? achMandateList,
      String? selectedAchValue,
      String? selectedContactNumber,
      String? errorMessage,
      bool? isUPIValid,
      List<ContactNumberEntity>? listContactNumber,
      String? eMandateStatus,
      String? loanAccountNumber,
      String? bankAccountNumber,
      bool? showLoader}) {
    return ACHMandateState(
        status: status ?? this.status,
        achMandateList: achMandateList ?? this.achMandateList,
        selectedAchValue: selectedAchValue ?? this.selectedAchValue,
        selectedContactNumber:
            selectedContactNumber ?? this.selectedContactNumber,
        errorMessage: errorMessage ?? this.errorMessage,
        isUPIValid: isUPIValid ?? this.isUPIValid,
        listContactNumber: listContactNumber ?? this.listContactNumber,
        eMandateStatus: eMandateStatus ?? this.eMandateStatus,
        loanAccountNumber: loanAccountNumber ?? this.loanAccountNumber,
        bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
        showLoader: showLoader ?? this.showLoader);
  }

  @override
  List<Object?> get props => [
        status,
        achMandateList,
        selectedAchValue,
        selectedContactNumber,
        errorMessage,
        isUPIValid,
        eMandateStatus,
        listContactNumber,
        loanAccountNumber,
        showLoader,
        bankAccountNumber
      ];
}
