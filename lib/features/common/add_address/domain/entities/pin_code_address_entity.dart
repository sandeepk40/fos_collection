import "package:equatable/equatable.dart";

class PinCodeAddressEnity extends Equatable {
  String? cityVillage;
  String? cityVillageCode;
  String? taluka;
  String? talukaCode;
  String? district;
  String? districtCode;
  String? state;
  String? stateCode;

  PinCodeAddressEnity({
    this.cityVillage,
    this.taluka,
    this.district,
    this.state,
    this.stateCode,
    this.talukaCode,
    this.districtCode,
    this.cityVillageCode,
  });

  @override
  List<Object?> get props => [
        cityVillage,
        taluka,
        district,
        state,
        cityVillageCode,
        talukaCode,
        districtCode,
        stateCode
      ];
}
