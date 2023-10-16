class AccountListingReqModel {
  String allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;

  AccountListingReqModel(
      {required this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize});
}
