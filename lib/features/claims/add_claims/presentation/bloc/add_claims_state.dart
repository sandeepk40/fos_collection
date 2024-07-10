part of "add_claims_bloc.dart";

enum AddClaimsStateStatus {
  none,
  loading,
  updateData,
  success,
  claimsUpdated,
  closePopup,
  failure,
  closeloader
}

class AddClaimsPageState extends Equatable {
  final AddClaimsStateStatus status;
  final List<String>? claimsPurposeList;
  final List<String>? claimsSubPurposeList;
  final List<String>? visitPurposeList;
  final List<String>? modeOfTravelList;
  final String? selectedVisitPurpose;
  SubmitClaimsRequest? addClaimsData;
  final bool? onSubmitButton;

  AddClaimsPageState(
      {this.status = AddClaimsStateStatus.none,
      this.claimsPurposeList,
      this.addClaimsData,
      this.visitPurposeList,
      this.onSubmitButton,
      this.selectedVisitPurpose,
      this.modeOfTravelList,
      this.claimsSubPurposeList});

  AddClaimsPageState copyWith(
      {AddClaimsStateStatus? status,
      String? selectedVisitPurpose,
      SubmitClaimsRequest? addClaimsData,
      List<String>? claimsPurposeList,
      bool? onSubmitButton,
      List<String>? visitPurposeList,
      List<String>? claimsSubPurposeList,
      List<String>? modeOfTravelList}) {
    return AddClaimsPageState(
        status: status ?? this.status,
        onSubmitButton: onSubmitButton ?? this.onSubmitButton,
        addClaimsData: addClaimsData ?? this.addClaimsData,
        selectedVisitPurpose: selectedVisitPurpose ?? this.selectedVisitPurpose,
        claimsPurposeList: claimsPurposeList ?? this.claimsPurposeList,
        modeOfTravelList: modeOfTravelList ?? this.modeOfTravelList,
        visitPurposeList: visitPurposeList ?? this.visitPurposeList,
        claimsSubPurposeList:
            claimsSubPurposeList ?? this.claimsSubPurposeList);
  }

  @override
  List<Object?> get props => [
        status,
        claimsPurposeList,
        claimsSubPurposeList,
        modeOfTravelList,
        onSubmitButton,
        visitPurposeList,
        addClaimsData,
        selectedVisitPurpose
      ];
}
