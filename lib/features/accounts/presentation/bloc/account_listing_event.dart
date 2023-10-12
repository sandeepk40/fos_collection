part of 'account_listing_bloc.dart';

@immutable
abstract class AccountListingEvent {}

class GetAccountListingEvent extends AccountListingEvent {
  final String allocationUser;
  final String? lastSyncDate;
  final int? pageNumber;
  final int? pageSize;
  GetAccountListingEvent(
      {required this.allocationUser, this.lastSyncDate, this.pageNumber, this.pageSize});
}
