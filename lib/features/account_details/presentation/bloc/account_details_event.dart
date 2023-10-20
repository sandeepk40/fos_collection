part of 'account_details_bloc.dart';

@immutable
abstract class AccountDetailsEvent {}

class GetAccountDetailsEvent extends AccountDetailsEvent {
  GetAccountDetailsEvent();
}
