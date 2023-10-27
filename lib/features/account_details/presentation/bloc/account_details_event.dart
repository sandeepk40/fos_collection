part of 'account_details_bloc.dart';

@immutable
abstract class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetAccountDetailsEvent extends AccountDetailsEvent {
  //TODO:  add request model
  final AccountDetailsRequestModel accountDetailsRequestModel;
  const GetAccountDetailsEvent({required this.accountDetailsRequestModel});
}
