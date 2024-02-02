import "package:equatable/equatable.dart";

import "../constants/app_strings.dart";

class ContactNumberEntity extends Equatable {
  int? id;
  String? phoneNumber;
  String? type;
  bool? isContactNumberValid;
  bool? isMobileNo;

  ContactNumberEntity(
      {this.id,
      this.phoneNumber,
      this.type,
      this.isContactNumberValid,
      this.isMobileNo});

  ContactNumberEntity copyWith() {
    return ContactNumberEntity(
        phoneNumber: phoneNumber,
        type: type,
        isContactNumberValid: isContactNumberValid,
        isMobileNo: isMobileNo);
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

  @override
  // TODO: implement props
  List<Object?> get props =>
      [id, phoneNumber, type, isContactNumberValid, isMobileNo];
}
