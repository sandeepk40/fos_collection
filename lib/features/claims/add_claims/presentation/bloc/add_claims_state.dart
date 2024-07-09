part of "add_claims_bloc.dart";

enum AddClaimsStateStatus {
  none,
  loading,
  success,
  claimsUpdated,
  failure,
  closeloader
}

class AddClaimsPageState extends Equatable {
  final AddClaimsStateStatus status;
  final List<String>? claimsPurposeList;
  final List<String>? claimsSubPurposeList;
  final List<String>? visitPurposeList;
  final List<String>? modeOfTravelList;

  AddClaimsPageState(
      {this.status = AddClaimsStateStatus.none,
      this.claimsPurposeList,
      this.visitPurposeList,
      this.modeOfTravelList,
      this.claimsSubPurposeList});

  AddClaimsPageState copyWith(
      {AddClaimsStateStatus? status,
      List<String>? claimsPurposeList,
      List<String>? visitPurposeList,
      List<String>? claimsSubPurposeList,
      List<String>? modeOfTravelList}) {
    return AddClaimsPageState(
        status: status ?? this.status,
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
        visitPurposeList
      ];
}
