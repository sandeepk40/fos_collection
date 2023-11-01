class AllocatedAccountsReqEntity {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  Map? filterSortAttributes;
  String? sortOrder;
  String? searchText;

  AllocatedAccountsReqEntity(
      {this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.filterSortAttributes,
      this.sortOrder,
      this.searchText
      });
}
