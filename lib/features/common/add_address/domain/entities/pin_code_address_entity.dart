import "package:equatable/equatable.dart";
import "sub_address_code_value_entity.dart";

class PinCodeAddressEnity extends Equatable {
  List<SubAddressCodeValueEntity>? talukas;
  List<SubAddressCodeValueEntity>? cities;
  String? district;
  String? districtCode;
  String? stateCode;
  String? state;

  PinCodeAddressEnity(
      {this.talukas,
      this.cities,
      this.district,
      this.districtCode,
      this.state,
      this.stateCode});

  @override
  List<Object?> get props =>
      [talukas, cities, district, districtCode, state, stateCode];
}
