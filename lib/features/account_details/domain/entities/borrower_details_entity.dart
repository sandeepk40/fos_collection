import 'dart:collection';

import 'package:equatable/equatable.dart';

class BorrowerDetailsEntity with EquatableMixin {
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

  String name() => '$firstName $middleName $lastName';

  LinkedHashMap<String, String> borrowerDetails() {
    LinkedHashMap<String, String> borrowerTableData = LinkedHashMap();
    if(isIndividual){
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
    }else{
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
    }
    return borrowerTableData;
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        middleName,
        fatherName,
        permanentAddress,
        currentAddress,
        officeAddress,
        mobileNumber,
        altMobileNumber,
        segment,
        segmentSubType,
        clusterId,
        borrowerTitle,
        isIndividual,
        representativeEmailId,
        representativeMobileNo,
        representativeDesignation,
        representativeName,
        officePhoneNo,
        businessAddress,
        registeredAddress,
        constitution,
        entityName,
      ];
}

class AddressEntity with EquatableMixin {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  AddressEntity({this.addressLine1, this.addressLine2, this.city, this.state});

  String address() {
    return '$addressLine1, $addressLine2, $city, $state';
  }

  @override
  List<Object?> get props => [addressLine1, addressLine2, city, state];
}
