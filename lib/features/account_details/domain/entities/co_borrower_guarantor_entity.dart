import "dart:collection";

import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

class CoBorrowerEntity {
  String? firstName;
  String? lastName;
  String? middleName;
  ContactAddressEntity? permanentAddress;
  ContactAddressEntity? currentAddress;
  String? mobileNumber;
  String? title;
  List<ContactAddressEntity>? contactAddresses;
  List<ContactNumberEntity>? contactNumbers;

  CoBorrowerEntity(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber,
      this.title,
      this.contactAddresses,
      this.contactNumbers}) {
    setupAddressMobile();
  }

  String name() => "${firstName ?? ""} ${middleName ?? ""} ${lastName ?? ""}";

  LinkedHashMap<String, List<TableCell>> getDetails() {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData[title ?? ""] = [TableCell(cellText: "", isHeader: true)];
    borrowerTableData["Name"] = [TableCell(cellText: name())];
    borrowerTableData["Permanent Address"] = [
      TableCell(cellText: permanentAddress?.address() ?? "")
    ];
    borrowerTableData["Current Address"] = [
      TableCell(cellText: currentAddress?.address() ?? "")
    ];
    borrowerTableData["Mobile Number"] = [
      TableCell(cellText: mobileNumber ?? "")
    ];
    return borrowerTableData;
  }

  void setupAddressMobile() {
    permanentAddress = getAddress(contactAddresses ?? [], kPermanent);
    currentAddress = getAddress(contactAddresses ?? [], kCurrentAddress);
    mobileNumber = getMobile(contactNumbers ?? [], kMobile);
  }

  ContactAddressEntity getAddress(List<ContactAddressEntity> contactAddresses, String type) {
    for (var address in contactAddresses) {
      if (address.type?.toLowerCase() == type.toLowerCase()) {
        return ContactAddressEntity(
            addressLine1: address.addressLine1,
            addressLine2: address.addressLine2,
            city: address.city,
            state: address.state,
            type: address.type);
      }
    }
    return ContactAddressEntity();
  }

  String getMobile(List<ContactNumberEntity> contactNumbers, String type) {
    for (var mobile in contactNumbers) {
      if (mobile.type?.toLowerCase() == type.toLowerCase()) {
        return mobile.phoneNumber ?? "";
      }
    }
    return "";
  }
}
