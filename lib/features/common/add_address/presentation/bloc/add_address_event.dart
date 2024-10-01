part of "add_address_bloc.dart";

sealed class AddAddressEvent {}

final class IntialDataEvent extends AddAddressEvent {
  IntialDataEvent();
}

final class SubmitButtonEvent extends AddAddressEvent {
  final String hpaNumber;
  final String phoneNumber;
  final String addressType;
  final String clusterId;
  final String email;

  SubmitButtonEvent(
      {required this.hpaNumber,
      required this.phoneNumber,
      required this.addressType,
      required this.clusterId,
      required this.email});
}

final class LocateFromMapEvent extends AddAddressEvent {
  String city;
  String? taluka;
  String district;
  String state;
  String addressLine1;
  String addressLine2;
  String addressLine3;
  String fullAddress;
  String pinCode;
  double latitude;
  double longitude;

  LocateFromMapEvent({
    required this.city,
    this.taluka,
    required this.district,
    required this.latitude,
    required this.longitude,
    required this.state,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
    required this.fullAddress,
    required this.pinCode,
  });
}

final class UpdateCityEvent extends AddAddressEvent {
  final String pinCode;
  final String cityName;

  UpdateCityEvent({
    required this.pinCode,
    required this.cityName,
  });
}

final class UpdatePinCodeEvent extends AddAddressEvent {
  final String pinCode;
  final bool pinCodeError;
  final bool isPinCodeSelected;

  UpdatePinCodeEvent(
      {required this.pinCode,
      required this.isPinCodeSelected,
      required this.pinCodeError});
}

final class UpdateFieldDataEvent extends AddAddressEvent {
  final AddAddressFields addAddressFields;
  final String value;

  UpdateFieldDataEvent({required this.addAddressFields, required this.value});
}
