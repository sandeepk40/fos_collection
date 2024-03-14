import "package:equatable/equatable.dart";

enum ACHMandateStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class ACHMandateState extends Equatable {
  final ACHMandateStatus status;
  final List<String> achMandateList;
  final String selectedAchValue;
  String selectedContactNumber;
  final String errorMessage;
  final bool isUPIValid;

  ACHMandateState({
    this.achMandateList = const [],
    this.status = ACHMandateStatus.none,
    this.selectedAchValue = "",
    this.selectedContactNumber = "",
    this.errorMessage = "",
    this.isUPIValid = false,
  });

  ACHMandateState copyWith(
      {ACHMandateStatus? status,
      List<String>? achMandateList,
      String? selectedAchValue,
      String? selectedContactNumber,
      String? errorMessage,
      bool? isUPIValid}) {
    return ACHMandateState(
        status: status ?? this.status,
        achMandateList: achMandateList ?? this.achMandateList,
        selectedAchValue: selectedAchValue ?? this.selectedAchValue,
        selectedContactNumber:
            selectedContactNumber ?? this.selectedContactNumber,
        errorMessage: errorMessage ?? this.errorMessage,
        isUPIValid: isUPIValid ?? this.isUPIValid);
  }

  @override
  List<Object?> get props => [
        status,
        achMandateList,
        selectedAchValue,
        selectedContactNumber,
        errorMessage,
        isUPIValid
      ];
}
