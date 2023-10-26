part of 'allocated_accounts_bloc.dart';


abstract class AllocatedAccountsEvent extends Equatable {
  const AllocatedAccountsEvent();

  @override
  List<Object> get props => [];
}

class GetAllocatedAccountsEvent extends AllocatedAccountsEvent {}

class ResetAllocatedAccountListEvent extends AllocatedAccountsEvent {}

class GetAccountListingEvent extends AllocatedAccountsEvent {
   GetAccountListingEvent(this.accountListingReqModel);

  final AllocatedAccountsReqModel accountListingReqModel;

  @override
  List<Object> get props => [accountListingReqModel];
}
