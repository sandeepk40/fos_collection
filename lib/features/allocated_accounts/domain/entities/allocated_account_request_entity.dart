class AllocatedAccountsReqEntity {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;

  AllocatedAccountsReqEntity(
      {this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize});
}
