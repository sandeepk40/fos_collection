class HpaSearchRequesttEntity {
  int? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  Map<String,String?>? filterSortAttributes;
  String? sortOrder;
  String? searchText;

  HpaSearchRequesttEntity(
      {this.lastSynchDate,
        this.pageNumber,
        this.pageSize,
        this.filterSortAttributes,
        this.sortOrder,
        this.searchText
      });
}
