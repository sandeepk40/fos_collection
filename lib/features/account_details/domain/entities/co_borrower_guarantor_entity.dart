class CoBorrowerGuarantorEntity {
  String? firstName;
  String? lastName;
  String? middleName;
  Address? permanentAddress;
  Address? currentAddress;
  String? mobileNumber;

  CoBorrowerGuarantorEntity(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber});
}

class Address {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  Address({this.addressLine1, this.addressLine2, this.city, this.state});
}
