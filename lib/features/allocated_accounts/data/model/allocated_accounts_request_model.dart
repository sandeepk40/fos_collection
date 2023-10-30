class AllocatedAccountsReqModel {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  List<String>? collectionStatus;
  List<String>? ageing;
  List<String>? rollRate;
  List<String>? actions;
  List<String>? frequencyOfPayments;
  String? sortBy;
  String? sortOrder;
  String? searchText;




  AllocatedAccountsReqModel(
      {this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.collectionStatus,
      this.ageing,
      this.rollRate,
      this.actions,
      this.frequencyOfPayments,
      this.sortBy,
      this.sortOrder,
      this.searchText
      });
}
