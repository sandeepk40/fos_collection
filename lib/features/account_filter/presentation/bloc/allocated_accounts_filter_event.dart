part of "allocated_accounts_filter_bloc.dart";

@immutable
abstract class AllocatedAccountsFilterEvent {}

class FetchAllocatedAccountsFilterDataEvent extends AllocatedAccountsFilterEvent{}

class ClearAllAllocatedAccountsFilterDataEvent extends AllocatedAccountsFilterEvent{}



