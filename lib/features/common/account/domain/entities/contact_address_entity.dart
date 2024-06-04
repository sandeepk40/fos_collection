import "package:equatable/equatable.dart";

import "../../../../../core/constants/app_strings.dart";

class AddressEntity with EquatableMixin {
  final int? primaryBorrowerAddressId;
  final String? primaryBorrowerAddressType;
  final String? addressLine1;
  final String? addressLine2;
  final String? addressLine3;
  final String? city;
  final String? state;
  final bool? isAddressValid;
  final String? zipCode;

  AddressEntity({
    this.primaryBorrowerAddressId,
    this.primaryBorrowerAddressType,
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.city,
    this.state,
    this.isAddressValid,
    this.zipCode,
  });

  AddressEntity copyWith() {
    return AddressEntity(
        primaryBorrowerAddressId: primaryBorrowerAddressId,
        primaryBorrowerAddressType: primaryBorrowerAddressType,
        addressLine1: addressLine1,
        addressLine2: addressLine2,
        addressLine3: addressLine3,
        city: city,
        state: state,
        isAddressValid: isAddressValid,
        zipCode: zipCode);
  }

  @override
  List<Object?> get props => [
        primaryBorrowerAddressId,
        primaryBorrowerAddressType,
        addressLine1,
        addressLine2,
        addressLine3,
        city,
        state,
        zipCode,
        isAddressValid
      ];

  String addessTypeName() {
    if (primaryBorrowerAddressType?.toLowerCase() ==
        kOfficeAddressType.toLowerCase()) {
      return kOfficeAddress;
    } else if (primaryBorrowerAddressType?.toLowerCase() ==
        kPermanentAddressType.toLowerCase()) {
      return kPermanentAddress;
    } else if (primaryBorrowerAddressType?.toLowerCase() ==
        kCurrentAddressType.toLowerCase()) {
      return kCurrentAddress;
    } else {
      return primaryBorrowerAddressType.toString();
    }
  }

  String address() {
    return "${addressString(addressLine1)} ${addressString(addressLine2)} ${addressString(addressLine3)} ${addressString(city)} ${addressString(state, delimiter: "")} ${zipCode?.toLowerCase() != "null" ? addressString(zipCode, delimiter: "") : ""}"
        .trim();
  }

  String addressString(String? text, {String delimiter = ","}) {
    return text != null && text.isNotEmpty ? "$text$delimiter" : "";
  }
}
