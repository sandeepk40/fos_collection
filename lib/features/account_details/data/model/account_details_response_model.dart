class AccountDetailsResponseModel {
  String? status;
  Data? data;

  AccountDetailsResponseModel({this.status, this.data});

  AccountDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? loanAccountNumber;
  PrimaryBorrower? primaryBorrower;
  List<CoBorrowers>? coBorrowers;

  Data({this.loanAccountNumber, this.primaryBorrower, this.coBorrowers});

  Data.fromJson(Map<String, dynamic> json) {
    loanAccountNumber = json['loanAccountNumber'];
    primaryBorrower = json['primaryBorrower'] != null
        ? PrimaryBorrower.fromJson(json['primaryBorrower'])
        : null;
    if (json['coborrowers'] != null) {
      coBorrowers = <CoBorrowers>[];
      json['coborrowers'].forEach((v) {
        coBorrowers!.add(CoBorrowers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['loanAccountNumber'] = loanAccountNumber;
    if (primaryBorrower != null) {
      data['primaryBorrower'] = primaryBorrower!.toJson();
    }
    if (coBorrowers != null) {
      data['coborrowers'] = coBorrowers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PrimaryBorrower {
  String? photo;
  String? firstName;
  String? lastName;
  String? middleName;
  String? clusterId;
  String? fatherName;
  Address? permanentAddress;
  Address? currentAddress;
  Address? officeAddress;
  String? mobileNumber;
  String? altMobileNumber;
  String? segment;
  String? segmentSubType;

  PrimaryBorrower(
      {this.photo,
      this.firstName,
      this.lastName,
      this.middleName,
      this.clusterId,
      this.fatherName,
      this.permanentAddress,
      this.currentAddress,
      this.officeAddress,
      this.mobileNumber,
      this.altMobileNumber,
      this.segment,
      this.segmentSubType});

  PrimaryBorrower.fromJson(Map<String, dynamic> json) {
    photo = json['photo'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    clusterId = json['clusterId'];
    fatherName = json['fatherName'];
    permanentAddress = json['Permanentaddress'] != null
        ? Address.fromJson(json['Permanentaddress'])
        : null;
    currentAddress = json['Currentaddress'] != null
        ? Address.fromJson(json['Currentaddress'])
        : null;
    officeAddress = json['Officeaddress'] != null
        ? Address.fromJson(json['Officeaddress'])
        : null;
    mobileNumber = json['Mobilenumber'];
    altMobileNumber = json['altMobileNumber'];
    segment = json['segment'];
    segmentSubType = json['segmentSubType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['photo'] = photo;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['middleName'] = middleName;
    data['clusterId'] = clusterId;
    data['fatherName'] = fatherName;
    if (permanentAddress != null) {
      data['Permanentaddress'] = permanentAddress!.toJson();
    }
    if (currentAddress != null) {
      data['Currentaddress'] = currentAddress!.toJson();
    }
    if (officeAddress != null) {
      data['Officeaddress'] = officeAddress!.toJson();
    }
    data['Mobilenumber'] = mobileNumber;
    data['altMobileNumber'] = altMobileNumber;
    data['segment'] = segment;
    data['segmentSubType'] = segmentSubType;
    return data;
  }
}

class Address {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  Address({this.addressLine1, this.addressLine2, this.city, this.state});

  Address.fromJson(Map<String, dynamic> json) {
    addressLine1 = json['addressLine1'];
    addressLine2 = json['addressLine2'];
    city = json['city'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['addressLine1'] = addressLine1;
    data['addressLine2'] = addressLine2;
    data['city'] = city;
    data['state'] = state;
    return data;
  }
}

class CoBorrowers {
  String? firstName;
  String? lastName;
  String? middleName;
  Address? permanentAddress;
  Address? currentAddress;
  String? mobileNumber;

  CoBorrowers(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.permanentAddress,
      this.currentAddress,
      this.mobileNumber});

  CoBorrowers.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    permanentAddress = json['permanentAddress'] != null
        ? Address.fromJson(json['permanentAddress'])
        : null;
    currentAddress = json['Currentaddress'] != null
        ? Address.fromJson(json['Currentaddress'])
        : null;
    mobileNumber = json['mobilenumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['middleName'] = middleName;
    if (permanentAddress != null) {
      data['permanentAddress'] = permanentAddress!.toJson();
    }
    if (currentAddress != null) {
      data['Currentaddress'] = currentAddress!.toJson();
    }
    data['mobilenumber'] = mobileNumber;
    return data;
  }
}
