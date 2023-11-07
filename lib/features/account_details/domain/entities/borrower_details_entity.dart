import "dart:collection";

import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

class BorrowerDetailsEntity {
  //Individual
  String? firstName;
  String? lastName;
  String? middleName;
  String? fatherName;
  AddressEntity? permanentAddress;
  AddressEntity? currentAddress;
  AddressEntity? officeAddress;
  String? mobileNumber;
  String? altMobileNumber;
  String? segment;
  String? segmentSubType;
  String? clusterId;

  //Non-Individual
  String? entityName;
  String? constitution;
  AddressEntity? registeredAddress;
  AddressEntity? businessAddress;
  String? officePhoneNo;
  String? representativeName;
  String? representativeDesignation;
  String? representativeMobileNo;
  String? representativeEmailId;

  bool isIndividual;
  String? borrowerTitle;

  BorrowerDetailsEntity({
    this.firstName,
    this.lastName,
    this.middleName,
    this.fatherName,
    this.permanentAddress,
    this.currentAddress,
    this.officeAddress,
    this.mobileNumber,
    this.altMobileNumber,
    this.segment,
    this.segmentSubType,
    this.clusterId,
    this.borrowerTitle,
    this.isIndividual = false,
    this.representativeEmailId,
    this.representativeMobileNo,
    this.representativeDesignation,
    this.representativeName,
    this.officePhoneNo,
    this.businessAddress,
    this.registeredAddress,
    this.constitution,
    this.entityName,
  });

  String name() => "$firstName $middleName $lastName";

  LinkedHashMap<String, List<TableCell>> borrowerDetails() {
    LinkedHashMap<String, List<TableCell>> borrowerTableData = LinkedHashMap();
    borrowerTableData["Basic Profile"] = [
      TableCell(cellText: "", isHeader: true)
    ];
    if (isIndividual) {
      borrowerTableData["CIF/Cluster ID"] = [
        TableCell(cellText: clusterId ?? "")
      ];
      borrowerTableData["Name"] = [TableCell(cellText: name())];
      borrowerTableData["Permanent Address"] = [
        TableCell(cellText: permanentAddress?.address() ?? "")
      ];
      borrowerTableData["Current Address"] = [
        TableCell(cellText: currentAddress?.address() ?? "")
      ];
      borrowerTableData["Office Address"] = [
        TableCell(cellText: officeAddress?.address() ?? "")
      ];
      borrowerTableData["Mobile Number"] = [
        TableCell(cellText: mobileNumber ?? "")
      ];
      borrowerTableData["Alternate Mobile Number"] = [
        TableCell(cellText: altMobileNumber ?? "")
      ];
      borrowerTableData["Customer Segmentation"] = [
        TableCell(cellText: segment ?? "")
      ];
      borrowerTableData["Customer Segmentation Sub-type"] = [
        TableCell(cellText: segmentSubType ?? "")
      ];
    } else {
      borrowerTableData["CIF/Cluster ID"] = [
        TableCell(cellText: clusterId ?? "")
      ];
      borrowerTableData["Entity Name"] = [
        TableCell(cellText: entityName ?? "")
      ];
      borrowerTableData["Constitution"] = [
        TableCell(cellText: constitution ?? "")
      ];
      borrowerTableData["Registered Address"] = [
        TableCell(cellText: registeredAddress?.address() ?? "")
      ];
      borrowerTableData["Business Address"] = [
        TableCell(cellText: businessAddress?.address() ?? "")
      ];
      borrowerTableData["Office Phone Number"] = [
        TableCell(cellText: officePhoneNo ?? "")
      ];
      borrowerTableData["Representative Name"] = [
        TableCell(cellText: representativeName ?? "")
      ];
      borrowerTableData["Representative Designation"] = [
        TableCell(cellText: representativeDesignation ?? "")
      ];
      borrowerTableData["Representative Mobile No"] = [
        TableCell(cellText: representativeMobileNo ?? "")
      ];
      borrowerTableData["Representative Email-ID"] = [
        TableCell(cellText: representativeEmailId ?? "")
      ];
    }
    return borrowerTableData;
  }
}

class AddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  AddressEntity({this.addressLine1, this.addressLine2, this.city, this.state});

  String address() {
    return "$addressLine1, $addressLine2, $city, $state";
  }
}
