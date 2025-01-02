import "transaction_type_entity.dart";

class AddTransactionListDropdownEntity {
  TransactionTypeData? value;
  int? listLength;
  int? transactionListLenth;
  String? selectedTransactionType;
  AddTransactionListDropdownEntity(
      {this.listLength,
      this.transactionListLenth,
      this.value,
      this.selectedTransactionType});
}
