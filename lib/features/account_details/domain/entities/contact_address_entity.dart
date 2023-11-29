import "package:fos_collection/core/constants/app_strings.dart";

class ContactAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? type;
  bool? isAddressValid;

  ContactAddressEntity({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.type,
    this.isAddressValid,
  });

  ContactAddressEntity copyWith() {
    return ContactAddressEntity(
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      type: type,
      isAddressValid: isAddressValid,
    );
  }

  String addessTypeName() {
    if (type?.toLowerCase() == kOffice.toLowerCase()) {
      return kOfficeCaption;
    } else if (type?.toLowerCase() == kPermanent.toLowerCase()) {
      return kPermanentCaption;
    } else if (type?.toLowerCase() == kCurrentAddress.toLowerCase()) {
      return kCurrentAddressCaption;
    } else if (type?.toLowerCase() == kRegistered.toLowerCase()) {
      return kRegisteredCaption;
    } else if (type?.toLowerCase() == kBusiness.toLowerCase()) {
      return kBusinessCaption;
    } else {
      return type.toString();
    }
  }

  String address() {
    return "${addressString(addressLine1)} ${addressString(addressLine2)} ${addressString(city)} ${addressString(state, delimiter: "")}".trim();
  }

  String addressString(String? text, {String delimiter = ","}) {
    return text != null && text.isNotEmpty ? "$text$delimiter" : "";
  }
}
