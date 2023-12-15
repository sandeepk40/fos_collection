import "../../../../core/constants/app_strings.dart";

class ContactNumberEntity {
  int? id;
  String? phoneNumber;
  String? type;
  bool? isContactNumberValid;

  ContactNumberEntity(
      {this.id, this.phoneNumber, this.type, this.isContactNumberValid});

  ContactNumberEntity copyWith() {
    return ContactNumberEntity(
      phoneNumber: phoneNumber,
      type: type,
      isContactNumberValid: isContactNumberValid,
    );
  }

  String contactTypeName() {
    if (type?.toLowerCase() == kPrimaryNumber.toLowerCase()) {
      return kMobileNumber;
    } else if (type?.toLowerCase() == kAlternateNumber.toLowerCase()) {
      return kAltMobileNumber;
    } else {
      return type.toString();
    }
  }
}
