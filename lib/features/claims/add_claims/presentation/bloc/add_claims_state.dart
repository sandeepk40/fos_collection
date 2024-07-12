part of "add_claims_bloc.dart";

enum AddClaimsStateStatus {
  none,
  loading,
  updateData,
  success,
  claimsUpdated,
  closePopup,
  failure,
  // closeloader
}

class AddClaimsPageState extends Equatable {
  Key? key;
  final AddClaimsStateStatus status;
  final List<String>? claimsPurposeList; //remove
  final List<String>? claimsSubPurposeList; //remove
  List<ClaimsPurposeSubPurposeMasterDataModel>? claimsPurpoeSubpurposeList = [];
  final List<String>? visitPurposeList;
  final List<String>? modeOfTravelList;
  final String? selectedVisitPurpose;
  final int? selectedIssuePosition;
  // final String? longitude;
  SubmitClaimsRequest? addClaimsData;
  final bool? onSubmitButton;
  final List<RestrictionType>? restriction;

  AddClaimsPageState(
      {this.status = AddClaimsStateStatus.none,
      this.key,
      this.claimsPurpoeSubpurposeList,
      this.restriction,
      this.selectedIssuePosition,
      // this.longitude,
      this.claimsPurposeList,
      this.addClaimsData,
      this.visitPurposeList,
      this.onSubmitButton,
      this.selectedVisitPurpose,
      this.modeOfTravelList,
      this.claimsSubPurposeList});

  AddClaimsPageState copyWith(
      {AddClaimsStateStatus? status,
      Key? key,
      List<ClaimsPurposeSubPurposeMasterDataModel>? claimsPurpoeSubpurposeList,
      int? selectedIssuePosition,
      // String? longitude,
      String? selectedVisitPurpose,
      SubmitClaimsRequest? addClaimsData,
      List<String>? claimsPurposeList,
      bool? onSubmitButton,
      List<String>? visitPurposeList,
      List<String>? claimsSubPurposeList,
      List<RestrictionType>? restriction,
      List<String>? modeOfTravelList}) {
    return AddClaimsPageState(
        status: status ?? this.status,
        claimsPurpoeSubpurposeList:
            claimsPurpoeSubpurposeList ?? this.claimsPurpoeSubpurposeList,
        selectedIssuePosition:
            selectedIssuePosition ?? this.selectedIssuePosition,
        // longitude: longitude ?? this.longitude,
        key: key ?? this.key,
        onSubmitButton: onSubmitButton ?? this.onSubmitButton,
        addClaimsData: addClaimsData ?? this.addClaimsData,
        selectedVisitPurpose: selectedVisitPurpose ?? this.selectedVisitPurpose,
        claimsPurposeList: claimsPurposeList ?? this.claimsPurposeList,
        modeOfTravelList: modeOfTravelList ?? this.modeOfTravelList,
        visitPurposeList: visitPurposeList ?? this.visitPurposeList,
        restriction: restriction ?? null,
        claimsSubPurposeList:
            claimsSubPurposeList ?? this.claimsSubPurposeList);
  }

  @override
  List<Object?> get props => [
        key,
        status,
        claimsPurpoeSubpurposeList,
        claimsPurposeList,
        claimsSubPurposeList,
        modeOfTravelList,
        onSubmitButton,
        selectedIssuePosition,
        // longitude,
        visitPurposeList,
        restriction,
        addClaimsData,
        selectedVisitPurpose
      ];
}
