class AllocatedAccountsReqModel {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;

  AllocatedAccountsReqModel(
      { this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize});
}
