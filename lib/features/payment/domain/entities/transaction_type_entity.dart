class TransactionType {
  String name;
  String? type;
  String? insurance;
  double value;
  String? transactionErrorMessage;

  TransactionType(
      {required this.name,
      this.type,
      required this.value,
      this.insurance,
      this.transactionErrorMessage});
}
