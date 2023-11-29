import "package:fos_collection/core/constants/app_strings.dart";

class ContactNumberEntity {
  String? phoneNumber;
  String? type;
  bool? isContactNumberValid;

  ContactNumberEntity({this.phoneNumber, this.type, this.isContactNumberValid});

  ContactNumberEntity copyWith() {
    return ContactNumberEntity(
      phoneNumber: phoneNumber,
      type: type,
      isContactNumberValid: isContactNumberValid,
    );
  }

  String contactTypeName() {
    if (type?.toLowerCase() == kOfficeNumber.toLowerCase()) {
      return kOfficeNumberCaption;
    } else if (type?.toLowerCase() == kRepresentativeMobileNo.toLowerCase()) {
      return kRepresentativeMobileNoCaption;
    } else if (type?.toLowerCase() == kPrimary.toLowerCase()) {
      return kPrimaryCaption;
    } else if (type?.toLowerCase() == kAlternateNumber.toLowerCase()) {
      return kAlternateNumberCaption;
    } else if (type?.toLowerCase() == kMobile.toLowerCase()) {
      return kMobileCaption;
    } else {
      return type.toString();
    }
  }
}
