import "package:equatable/equatable.dart";

import "../../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "sub_address_code_value_entity.dart";

class AddAddressEntity extends Equatable {
  String? addressLine1;
  String? addressLine2;
  String? addressLine3;
  String? pincode;
  bool? isPinCodeValid;
  String? cityVillage;
  String? cityVillageCode;
  String? taluka;
  String? talukaCode;
  String? district;
  String? districtCode;
  String? state;
  String? stateCode;
  String? fullAddress;
  double? latitiude;
  double? longitude;
  bool? isSubmitEnabled;
  List<String>? cities;
  List<String>? talukas;
  List<SubAddressCodeValueEntity>? citiesObj;
  List<SubAddressCodeValueEntity>? talukasObj;

  AddAddressEntity({
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.pincode,
    this.cityVillage,
    this.cityVillageCode,
    this.taluka,
    this.talukaCode,
    this.district,
    this.districtCode,
    this.state,
    this.stateCode,
    this.isSubmitEnabled,
    this.isPinCodeValid,
    this.fullAddress,
    this.latitiude,
    this.longitude,
    this.cities,
    this.talukas,
    this.citiesObj,
    this.talukasObj,
  });

  @override
  List<Object?> get props => [
        addressLine1,
        addressLine2,
        addressLine3,
        pincode,
        cityVillage,
        cityVillageCode,
        taluka,
        talukaCode,
        district,
        districtCode,
        state,
        stateCode,
        isPinCodeValid,
        fullAddress,
        latitiude,
        longitude,
        isSubmitEnabled,
        cities,
        talukas,
        citiesObj,
        talukasObj,
      ];
}
