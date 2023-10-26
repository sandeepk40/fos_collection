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
      this.segmentSubType});
}

class Address {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  Address({this.addressLine1, this.addressLine2, this.city, this.state});
}
