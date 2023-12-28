class TransactionType {
  String name;
  String? insurance;
  double value;
  String? transactionErrorMessage;

  TransactionType(this.name, this.value, this.insurance,
      {this.transactionErrorMessage});
}
