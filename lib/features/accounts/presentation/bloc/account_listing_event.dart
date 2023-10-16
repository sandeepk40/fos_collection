part of 'account_listing_bloc.dart';

@immutable
abstract class AccountListingEvent {}

class GetAccountListingEvent extends AccountListingEvent {
  final AccountListingReqModel? accountListingReqModel;
  GetAccountListingEvent(
      {this.accountListingReqModel});
}
