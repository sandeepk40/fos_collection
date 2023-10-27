import 'dart:collection';

class BorrowerDetailsEntity {
  String? firstName;
  String? lastName;
  String? middleName;
  String? fatherName;
  Address? permanentAddress;
  Address? currentAddress;
  Address? officeAddress;
  String? mobileNumber;
  String? altMobileNumber;
  String? segment;
  String? segmentSubType;
  String? clusterId;
  String? borrowerTitle;

  BorrowerDetailsEntity(
      {this.firstName,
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
      this.borrowerTitle});

  String name() => '$firstName $middleName $lastName';

  LinkedHashMap<String, String> borrowerDetails() {
    LinkedHashMap<String, String> borrowerTableData = LinkedHashMap();
    borrowerTableData['CIF/Cluster ID'] = clusterId ?? '';
    borrowerTableData['Name'] = name();
    borrowerTableData['Permanent Address'] = permanentAddress?.address() ?? '';
    borrowerTableData['Current Address'] = currentAddress?.address() ?? '';
    borrowerTableData['Office Address'] = officeAddress?.address() ?? '';
    borrowerTableData['Mobile Number'] = mobileNumber ?? '';
    borrowerTableData['Alternate Mobile Number'] = altMobileNumber ?? '';
    borrowerTableData['Customer Segmentation'] = segment ?? '';
    borrowerTableData['Customer Segmentation Sub-type'] = segmentSubType ?? '';
    return borrowerTableData;
  }
}

class Address {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  Address({this.addressLine1, this.addressLine2, this.city, this.state});

  String address() {
    return '$addressLine1, $addressLine2, $city, $state';
  }
}
