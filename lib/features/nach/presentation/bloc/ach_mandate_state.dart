import "package:equatable/equatable.dart";

enum ACHMandateStatus {
  initial,
  success,
  loading,
  failure,
  eMandateSuccess,
  eMandateFailure,
  none,
}

class ACHMandateState extends Equatable {
  final ACHMandateStatus status;
  final List<String> achMandateList;
  final String selectedAchValue;
  final String selectedContactNumber;
  final String errorMessage;
  final bool isUPIValid;
  final String eMandateStatus;

  ACHMandateState(
      {this.achMandateList = const [],
      this.status = ACHMandateStatus.none,
      this.selectedAchValue = "",
      this.selectedContactNumber = "",
      this.errorMessage = "",
      this.isUPIValid = false,
      this.eMandateStatus = ""});

  ACHMandateState copyWith(
      {ACHMandateStatus? status,
      List<String>? achMandateList,
      String? selectedAchValue,
      String? selectedContactNumber,
      String? errorMessage,
      bool? isUPIValid,
      String? eMandateStatus}) {
    return ACHMandateState(
        status: status ?? this.status,
        achMandateList: achMandateList ?? this.achMandateList,
        selectedAchValue: selectedAchValue ?? this.selectedAchValue,
        selectedContactNumber:
            selectedContactNumber ?? this.selectedContactNumber,
        errorMessage: errorMessage ?? this.errorMessage,
        isUPIValid: isUPIValid ?? this.isUPIValid,
        eMandateStatus: eMandateStatus ?? this.eMandateStatus);
  }

  @override
  List<Object?> get props => [
        status,
        achMandateList,
        selectedAchValue,
        selectedContactNumber,
        errorMessage,
        isUPIValid,
        eMandateStatus
      ];
}
