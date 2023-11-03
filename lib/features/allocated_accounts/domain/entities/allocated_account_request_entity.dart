class AllocatedAccountsReqEntity {
  int? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  String? searchText;

  AllocatedAccountsReqEntity(
      {this.lastSynchDate, this.pageNumber, this.pageSize, this.searchText});
}
