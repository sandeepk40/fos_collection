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

  bool isSameValues(AddAddressEntity? addAddressEntity,
      AddAddressEntity? locateOnMapAddAddressEnity) {
    return addAddressEntity?.addressLine1 ==
            locateOnMapAddAddressEnity?.addressLine1 &&
        addAddressEntity?.addressLine2 ==
            locateOnMapAddAddressEnity?.addressLine2 &&
        addAddressEntity?.addressLine3 ==
            locateOnMapAddAddressEnity?.addressLine3 &&
        addAddressEntity?.pincode == locateOnMapAddAddressEnity?.pincode &&
        addAddressEntity?.cityVillage ==
            locateOnMapAddAddressEnity?.cityVillage &&
        addAddressEntity?.taluka == locateOnMapAddAddressEnity?.taluka &&
        addAddressEntity?.state == locateOnMapAddAddressEnity?.state &&
        addAddressEntity?.district == locateOnMapAddAddressEnity?.district;
  }

  AddAddressEntity copyWith({
    String? addressLine1,
    String? addressLine2,
    String? addressLine3,
    String? pincode,
    String? cityVillage,
    String? taluka,
    String? district,
    String? state,
  }) {
    return AddAddressEntity(
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      addressLine3: addressLine3 ?? this.addressLine3,
      pincode: pincode ?? this.pincode,
      cityVillage: cityVillage ?? this.cityVillage,
      taluka: taluka ?? this.taluka,
      district: district ?? this.district,
      state: state ?? this.state,
    );
  }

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
