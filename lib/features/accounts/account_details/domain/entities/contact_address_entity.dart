import "../../../../../core/constants/app_strings.dart";

class ContactAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? type;
  bool? isAddressValid;
  bool? isMainContact;

  ContactAddressEntity({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.type,
    this.isAddressValid,
    this.isMainContact,
  });

  ContactAddressEntity copyWith() {
    return ContactAddressEntity(
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      type: type,
      isAddressValid: isAddressValid,
      isMainContact: isMainContact,
    );
  }

  String addessTypeName() {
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
    return "${addressString(addressLine1)} ${addressString(addressLine2)} ${addressString(city)} ${addressString(state, delimiter: "")}"
        .trim();
  }

  String addressString(String? text, {String delimiter = ","}) {
    return text != null && text.isNotEmpty ? "$text$delimiter" : "";
  }
}
