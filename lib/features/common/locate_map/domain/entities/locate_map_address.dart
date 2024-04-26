import "package:equatable/equatable.dart";

class LocateMapAddress extends Equatable {
  String? addressLine1;
  String? addressLine2;
  String? addressLine3;
  String? city;
  String? state;
  String? district;
  String? pinCode;
  String? fullAddress;
  double? latitude;
  double? longitude;

  LocateMapAddress(
      {this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.city,
      this.state,
      this.district,
      this.pinCode,
      this.latitude,
      this.longitude,
      this.fullAddress});

  @override
  List<Object?> get props => [
        addressLine1,
        addressLine2,
        addressLine3,
        city,
        state,
        district,
        pinCode,
        latitude,
        longitude,
        fullAddress
      ];
}
