class AllocatedAccountsReqEntity {
  int? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  Map<String,String?>? filterSortAttributes;
  String? sortOrder;
  String? searchText;

  AllocatedAccountsReqEntity(
      {this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.filterSortAttributes,
      this.sortOrder,
      this.searchText
      });
}
