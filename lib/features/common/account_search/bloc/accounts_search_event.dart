part of "accounts_search_bloc.dart";

sealed class AccountsSearchEvent extends Equatable {
  const AccountsSearchEvent();

  @override
  List<Object> get props => [];
}

final class OnSearchTypeEvent extends AccountsSearchEvent {
  final String? searchText;
  const OnSearchTypeEvent({this.searchText});
  @override
  List<Object> get props => [searchText!];
}
