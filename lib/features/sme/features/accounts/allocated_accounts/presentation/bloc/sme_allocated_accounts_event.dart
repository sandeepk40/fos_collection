part of "sme_allocated_accounts_bloc.dart";

sealed class SmeAllocatedAccountsEvent extends Equatable {
  const SmeAllocatedAccountsEvent();
  @override
  List<Object> get props => [];
}

final class LoadMoreAllocatedAccountsEvent extends SmeAllocatedAccountsEvent {}

final class GetAllocatedAccountsEvent extends SmeAllocatedAccountsEvent {
  const GetAllocatedAccountsEvent({this.hpaNumbers = ""});
  final String hpaNumbers;
}

final class OnSearchWidgetTapEvent extends SmeAllocatedAccountsEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

final class OnSearchIconTapEvent extends SmeAllocatedAccountsEvent {
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
}

final class OnLinkedLoanTapEvent extends SmeAllocatedAccountsEvent {
  final String hpa;
  const OnLinkedLoanTapEvent({required this.hpa});

  @override
  List<Object> get props => [hpa];
}
