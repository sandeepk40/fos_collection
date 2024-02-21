class AllocatedAccountsReqEntity {
  int? lastSynchDate;
  int? pageNumber;
  String? calendarDate;
  int? pageSize;
  Map<String, String?>? filterSortAttributes;
  Map<String, bool>? additionalFilterAttributes;
  String? sortOrder;
  String? searchText;
  bool? globalSearch;

  AllocatedAccountsReqEntity(
      {this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.filterSortAttributes,
      this.additionalFilterAttributes,
      this.sortOrder,
      this.searchText,
      this.calendarDate,
      this.globalSearch});
}
