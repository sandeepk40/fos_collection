class TransactionType {
  String name;
  String type;
  String? insurance;
  double value;
  String? transactionErrorMessage;

  TransactionType(this.name,this.type, this.value, this.insurance,
      {this.transactionErrorMessage});
}
