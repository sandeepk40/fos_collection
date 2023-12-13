part of "payment_landing_bloc.dart";


@immutable
abstract class PaymentEvent {}

class HpaNumberSearchEvent extends PaymentEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  HpaNumberSearchEvent({this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}
