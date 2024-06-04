import "../../../../../core/constants/app_strings.dart";

class ContactAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? addressLine3;
  String? city;
  String? state;
  String? type;
  String? zipCode;
  bool? isAddressValid;
  bool? isMainContact;
  int? addressIndex;

  ContactAddressEntity({
    this.addressLine1,
    this.addressLine2,
    this.addressLine3,
    this.city,
    this.state,
    this.type,
    this.zipCode,
    this.isAddressValid,
    this.isMainContact,
    this.addressIndex,
  });

  ContactAddressEntity copyWith() {
    return ContactAddressEntity(
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      addressLine3: addressLine3,
      city: city,
      state: state,
      type: type,
      zipCode: zipCode,
      isAddressValid: isAddressValid,
      isMainContact: isMainContact,
      addressIndex: addressIndex,
    );
  }

  String addressTypeName() {
    if (type?.toLowerCase() == kOfficeAddressType.toLowerCase()) {
      return kOfficeAddress;
    } else if (type?.toLowerCase() == kPermanentAddressType.toLowerCase()) {
      return kPermanentAddress;
    } else if (type?.toLowerCase() == kCurrentAddressType.toLowerCase()) {
      return kCurrentAddress;
    } else {
      return type.toString();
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
