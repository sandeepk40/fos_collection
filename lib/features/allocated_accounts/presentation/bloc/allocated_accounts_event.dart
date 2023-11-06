part of "allocated_accounts_bloc.dart";


abstract class AllocatedAccountsEvent extends Equatable {
  const AllocatedAccountsEvent();

  @override
  List<Object> get props => [];
}

class GetAllocatedAccountsEvent extends AllocatedAccountsEvent {
  GetAllocatedAccountsEvent({this.accountListingReqModel});

  final AllocatedAccountsReqEntity? accountListingReqModel;

  @override
  List<Object> get props {
    return [accountListingReqModel ?? "default_value"]; // Use a default value if it's null
  }
}

class ResetAllocatedAccountListEvent extends AllocatedAccountsEvent {}

class OnSearchWidgetTapEvent extends AllocatedAccountsEvent{
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

class OnSearchIconTapEvent extends AllocatedAccountsEvent{
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
}

