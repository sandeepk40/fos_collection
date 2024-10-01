part of "add_claims_bloc.dart";

enum AddClaimsStateStatus {
  none,
  loading,
  success,
  claimsUpdated,
  closePopup,
  failure,
}

final class AddClaimsPageState extends Equatable {
  Key? key;
  final AddClaimsStateStatus status;
  List<NestedConfigDropdown>? claimsPurposeSubpurposeList = [];
  final List<String>? visitPurposeList;
  final List<String>? modeOfTravelList;
  final String? selectedVisitPurpose;
  final int? selectedIssuePosition;
  SubmitClaimsRequest? addClaimsData;
  final bool? onSubmitButton;
  final List<RestrictionType>? restriction;

  AddClaimsPageState({
    this.status = AddClaimsStateStatus.none,
    this.key,
    this.claimsPurposeSubpurposeList,
    this.restriction,
    this.selectedIssuePosition = -1,
    this.addClaimsData,
    this.visitPurposeList,
    this.onSubmitButton,
    this.selectedVisitPurpose,
    this.modeOfTravelList,
  });

  AddClaimsPageState copyWith(
      {AddClaimsStateStatus? status,
      Key? key,
      List<NestedConfigDropdown>? claimsPurposeSubpurposeList,
      int? selectedIssuePosition,
      String? selectedVisitPurpose,
      SubmitClaimsRequest? addClaimsData,
      bool? onSubmitButton,
      List<String>? visitPurposeList,
      List<RestrictionType>? restriction,
      List<String>? modeOfTravelList}) {
    return AddClaimsPageState(
      status: status ?? this.status,
      claimsPurposeSubpurposeList:
          claimsPurposeSubpurposeList ?? this.claimsPurposeSubpurposeList,
      selectedIssuePosition:
          selectedIssuePosition ?? this.selectedIssuePosition,
      key: key ?? this.key,
      onSubmitButton: onSubmitButton ?? this.onSubmitButton,
      addClaimsData: addClaimsData ?? this.addClaimsData,
      selectedVisitPurpose: selectedVisitPurpose ?? this.selectedVisitPurpose,
      modeOfTravelList: modeOfTravelList ?? this.modeOfTravelList,
      visitPurposeList: visitPurposeList ?? this.visitPurposeList,
      restriction: restriction ?? null,
    );
  }

  @override
  List<Object?> get props => [
        key,
        status,
        claimsPurposeSubpurposeList,
        modeOfTravelList,
        onSubmitButton,
        selectedIssuePosition,
        visitPurposeList,
        restriction,
        addClaimsData,
        selectedVisitPurpose
      ];
}
