import "package:equatable/equatable.dart";

class AllocatedAccountsReqEntity extends Equatable {
  int? lastSynchDate;
  int? pageNumber;
  String? calendarDate;
  int? pageSize;
  Map<String, String?>? filterSortAttributes;
  Map<String, bool>? additionalFilterAttributes;
  String? sortOrder;
  String? repoStock;
  String? searchText;
  bool? globalSearch;
  String? sapCode;

  AllocatedAccountsReqEntity(
      {this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.filterSortAttributes,
      this.additionalFilterAttributes,
      this.sortOrder,
      this.repoStock,
      this.searchText,
      this.calendarDate,
      this.sapCode,
      this.globalSearch});

  @override
  List<Object?> get props => [
        lastSynchDate,
        pageNumber,
        pageSize,
        filterSortAttributes,
        additionalFilterAttributes,
        sortOrder,
        repoStock,
        searchText,
        calendarDate,
        sapCode,
        globalSearch
      ];
}
