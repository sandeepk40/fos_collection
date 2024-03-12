part of "accounts_search_bloc.dart";



abstract class AccountsSearchEvent extends Equatable {
  const AccountsSearchEvent();

  @override
  List<Object> get props => [];
}


class OnSearchTypeEvent extends AccountsSearchEvent {
  final String? searchText;
  const OnSearchTypeEvent({this.searchText});
  @override
  List<Object> get props => [searchText!];
}

