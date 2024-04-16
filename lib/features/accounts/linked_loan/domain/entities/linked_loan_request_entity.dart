class LinkedLoanRequestEntity {
  String clusterId;
  String hpaNo;
  int? pageNumber;
  int? pageSize;
  String? searchText;
  String? contactStatus;
  String? businessLine;
  String? executiveSapCode;

  LinkedLoanRequestEntity({
    required this.clusterId,
    required this.hpaNo,
    this.pageNumber,
    this.pageSize,
    this.searchText,
    this.contactStatus,
    this.businessLine,
    this.executiveSapCode,
  });
}
