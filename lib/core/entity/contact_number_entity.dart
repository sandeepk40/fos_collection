import "package:equatable/equatable.dart";

import "../constants/app_strings.dart";

class ContactNumberEntity extends Equatable {
  int? id;
  String? phoneNumber;
  String? type;
  bool? isInvalidContactNumber;
  bool? isMobileNo;
  bool? isMainContact;
  int? contactIndex;
  bool? isMobileMasked;

  ContactNumberEntity(
      {this.id,
      this.phoneNumber,
      this.type,
      this.isMobileMasked,
      this.isInvalidContactNumber,
      this.isMobileNo,
      this.isMainContact,
      this.contactIndex});

  ContactNumberEntity copyWith() {
    return ContactNumberEntity(
        id: id,
        phoneNumber: phoneNumber,
        type: type,
        isMobileMasked: isMobileMasked,
        isInvalidContactNumber: isInvalidContactNumber,
        isMobileNo: isMobileNo,
        isMainContact: isMainContact,
        contactIndex: contactIndex);
  }

  String contactTypeName() {
    if (type?.toLowerCase() == kPrimaryNumber.toLowerCase()) {
      return kMobileNumber;
    } else if (type?.toLowerCase() == kAlternateNumber.toLowerCase()) {
      return kAltMobileNumber;
    } else {
      return type ?? "";
    }
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
        id,
        phoneNumber,
        type,
        isInvalidContactNumber,
        isMobileNo,
        isMainContact,
        isMobileMasked
      ];
}
