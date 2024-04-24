part of 'add_address_bloc.dart';

@immutable
abstract class AddAddressEvent {}

class IntialDataEvent extends AddAddressEvent {
  IntialDataEvent();
}

class SubmitButtonEvent extends AddAddressEvent {
  final String hpaNumber;
  final String phoneNumber;
  final String addressType;

  SubmitButtonEvent(
      {required this.hpaNumber,
      required this.phoneNumber,
      required this.addressType});
}

class LocateFromMapEvent extends AddAddressEvent {
  String city;
  String? taluka;
  String district;
  String state;
  String address;
  String addressLine1;
  String addressLine2;
  String addressLine3;

  LocateFromMapEvent({
    required this.address,
    required this.city,
    this.taluka,
    required this.district,
    required this.state,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
  });
}

class UpdatePinCodeEvent extends AddAddressEvent {
  final String pinCode;
  final bool pinCodeError;
  final bool isPinCodeSelected;

  UpdatePinCodeEvent(
      {required this.pinCode,
      required this.isPinCodeSelected,
      required this.pinCodeError});
}

class UpdateFieldDataEvent extends AddAddressEvent {
  final AddAddressFields addAddressFields;
  final String value;

  UpdateFieldDataEvent({required this.addAddressFields, required this.value});
}
