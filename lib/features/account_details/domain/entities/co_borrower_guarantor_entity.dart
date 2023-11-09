import "dart:collection";

import "package:fos_collection/features/account_details/domain/entities/address_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

class CoBorrowerEntity {
  String? firstName;
  String? lastName;
  String? middleName;
  AddressEntity? permanentAddress;
  AddressEntity? currentAddress;
  String? mobileNumber;
  String? title;

  CoBorrowerEntity(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber,
      this.title});

  String name() => "$firstName $middleName $lastName";

  LinkedHashMap<String, List<TableCell>> coBorrowerDetails() {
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
}
