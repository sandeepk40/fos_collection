class TransactionTypeData {
  String name;
  int code;
  List<TransactionTypeData>? children = [];
  double value;
  String? transactionErrorMessage;
  String? selectedChildName;
  double? dueAmount;

  TransactionTypeData(
      {required this.name,
      this.children,
      required this.code,
      required this.value,
      this.selectedChildName,
      this.dueAmount,
      this.transactionErrorMessage});
}
