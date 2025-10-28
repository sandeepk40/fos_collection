import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../abstract_entities/borrower_information_abstract_entity.dart";
import "contact_address_entity.dart";
import "../../presentation/ui/components/table_widget.dart";

class CoBorrowerEntity extends BorrowerInformationEntity {
  String? firstName;
  String? lastName;
  String? middleName;
  ContactAddressEntity? permanentAddress;
  ContactAddressEntity? currentAddress;
  @override
  String? mobileNumber;
  String? title;
  List<ContactAddressEntity>? contactAddresses;
  @override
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

  LinkedHashMap<String, List<TableCell>> getDetails(int index) {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData["${title ?? ""} $index"] = [
      TableCell(cellText: "", isHeader: true)
    ];
    borrowerTableData[kName] = [TableCell(cellText: name())];
    borrowerTableData[kPermanentAddress] = [
      TableCell(cellText: permanentAddress?.address() ?? "")
    ];
    borrowerTableData[kCurrentAddress] = [
      TableCell(cellText: currentAddress?.address() ?? "")
    ];
    borrowerTableData[kMobileNumber] = [
      TableCell(cellText: mobileNumber ?? "")
    ];
    return borrowerTableData;
  }

  LinkedHashMap<String, List<TableCell>> getSmeDetails(int index) {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData["${title ?? ""}"] = [
      TableCell(cellText: "", isHeader: true)
    ];
    borrowerTableData[kName] = [TableCell(cellText: name())];
    borrowerTableData[kPermanentAddress] = [
      TableCell(cellText: permanentAddress?.addressLine1 ?? "")
    ];
    borrowerTableData[kCurrentAddress] = [
      TableCell(cellText: currentAddress?.addressLine1 ?? "")
    ];
    borrowerTableData[kMobileNumber] = [
      TableCell(cellText: mobileNumber ?? "")
    ];
    return borrowerTableData;
  }

  void setupAddressMobile() {
    permanentAddress =
        getAddress(contactAddresses ?? [], kPermanentAddressType);
    currentAddress = getAddress(contactAddresses ?? [], kCurrentAddressType);
    //mobileNumber = getMobile(contactNumbers ?? [], kPrimaryNumber);
  }

  ContactAddressEntity getAddress(
      List<ContactAddressEntity> contactAddresses, String type) {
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
