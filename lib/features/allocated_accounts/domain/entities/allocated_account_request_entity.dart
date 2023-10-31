class AllocatedAccountsReqEntity {
  String? allocationUser;
  String? lastSynchDate;
  int? pageNumber;
  int? pageSize;
  String? collectionStatus;
  String? ageing;
  String? rollRate;
  String? actions;
  String? frequencyOfPayments;
  String? riskRating;
  String? sortBy;
  String? sortOrder;
  String? searchText;

  AllocatedAccountsReqEntity(
      {this.allocationUser,
      this.lastSynchDate,
      this.pageNumber,
      this.pageSize,
      this.collectionStatus,
      this.ageing,
      this.rollRate,
      this.actions,
      this.frequencyOfPayments,
      this.riskRating,
      this.sortBy,
      this.sortOrder,
      this.searchText
      });
}
