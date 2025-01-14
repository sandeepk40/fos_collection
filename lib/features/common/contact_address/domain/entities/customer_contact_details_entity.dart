class CustomerContactDetailsEntity {
  CustomerContactDetailsEntity({this.customerAddresses, this.customerContacts});

  List<CustomerAddresses>? customerAddresses;
  List<CustomerContacts>? customerContacts;
}

class CustomerAddresses {
  int? addressId;
  String? loanAccountNumber;
  String? clusterId;
  String? addressLine1;
  String? addressLine2;
  String? addressLine3;
  String? city;
  String? state;
  String? zipCode;
  String? addressType;
  String? createdDt;
  String? updateddt;
  bool? isAdressInvalid;

  CustomerAddresses(
      {this.addressId,
      this.loanAccountNumber,
      this.clusterId,
      this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.city,
      this.state,
      this.zipCode,
      this.addressType,
      this.createdDt,
      this.updateddt,
      this.isAdressInvalid});
}

class CustomerContacts {
  int? contactid;
  String? loanaccountnumber;
  String? clusterId;
  String? phoneNumber;
  String? phoneType;
  bool? isMobileNo;
  bool? isContactInvalid;
  String? createdDt;
  String? updatedDt;
  bool? isUnverified;

  CustomerContacts({
    this.contactid,
    this.loanaccountnumber,
    this.clusterId,
    this.phoneNumber,
    this.phoneType,
    this.isMobileNo,
    this.isContactInvalid,
    this.createdDt,
    this.updatedDt,
    this.isUnverified = false,
  });
}
