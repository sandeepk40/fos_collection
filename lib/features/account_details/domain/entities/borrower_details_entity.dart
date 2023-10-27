import 'dart:collection';

class BorrowerDetailsEntity {
  //Individual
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

  //Non-Individual
  String? entityName;
  String? constitution;
  Address? registeredAddress;
  Address? businessAddress;
  String? officePhoneNo;
  String? representativeName;
  String? representativeDesignation;
  String? representativeMobileNo;
  String? representativeEmailId;

  String? entityType;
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
    this.entityType,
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

  String name() => '$firstName $middleName $lastName';

  LinkedHashMap<String, String> borrowerDetails() {
    LinkedHashMap<String, String> borrowerTableData = LinkedHashMap();
    switch (entityType?.toLowerCase()) {
      case 'individual':
        borrowerTableData['CIF/Cluster ID'] = clusterId ?? '';
        borrowerTableData['Name'] = name();
        borrowerTableData['Permanent Address'] =
            permanentAddress?.address() ?? '';
        borrowerTableData['Current Address'] = currentAddress?.address() ?? '';
        borrowerTableData['Office Address'] = officeAddress?.address() ?? '';
        borrowerTableData['Mobile Number'] = mobileNumber ?? '';
        borrowerTableData['Alternate Mobile Number'] = altMobileNumber ?? '';
        borrowerTableData['Customer Segmentation'] = segment ?? '';
        borrowerTableData['Customer Segmentation Sub-type'] =
            segmentSubType ?? '';
        break;
      case 'non-individual':
        borrowerTableData['CIF/Cluster ID'] = clusterId ?? '';
        borrowerTableData['Entity Name'] = entityName ?? '';
        borrowerTableData['Constitution'] = constitution ?? '';
        borrowerTableData['Registered Address'] =
            registeredAddress?.address() ?? '';
        borrowerTableData['Business Address'] =
            businessAddress?.address() ?? '';
        borrowerTableData['Office Phone Number'] = officePhoneNo ?? '';
        borrowerTableData['Representative Name'] = representativeName ?? '';
        borrowerTableData['Representative Designation'] =
            representativeDesignation ?? '';
        borrowerTableData['Representative Mobile No'] =
            representativeMobileNo ?? '';
        borrowerTableData['Representative Email-ID'] =
            representativeEmailId ?? '';
        break;
    }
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
