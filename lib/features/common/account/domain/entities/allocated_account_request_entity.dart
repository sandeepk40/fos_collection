class AllocatedAccountsReqEntity {
  int? lastSynchDate;
  int? pageNumber;
  String? calendarDate;
  int? pageSize;
  Map<String, String?>? filterSortAttributes;
  String? sortOrder;
  String? searchText;
  bool? globalSearch;

  AllocatedAccountsReqEntity(
      {this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.filterSortAttributes,
      this.sortOrder,
      this.searchText,
      this.calendarDate,
      this.globalSearch});
}
