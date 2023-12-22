part of "bank_branch_deposition_bloc.dart";

@immutable
abstract class BankBranchDepositionEvent {}

class SelectPlaceOfDepositEvent extends BankBranchDepositionEvent {
  final PlaceOfDepositType placeOfDepositType;

  SelectPlaceOfDepositEvent(this.placeOfDepositType);
}
