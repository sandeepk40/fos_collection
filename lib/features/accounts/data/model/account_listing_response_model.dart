class AccountListingItemModel {
  AccountListingItemModel({
      required this.hpaNumber,
      required this.firstName,
      this.middleName,
      required this.lastName,
      this.overdueDemand, 
      this.currentDemand, 
      required this.riskRating,
      this.openingDPD, 
      required this.isCCReferred,
      this.dueDate, 
      this.badDebtDate, 
      this.lastEmiDate, 
      this.disposalLossAmount, 
      this.dlDate, 
      this.currentDPD, 
      required this.accountStatus,});

  AccountListingItemModel.fromJson(dynamic json) {
    hpaNumber = json['hpaNumber'];
    firstName = json['customerFirstName'];
    middleName = json['customerMiddleName'];
    lastName = json['customerLastName'];
    overdueDemand = json['overdueDemand'];
    currentDemand = json['currentDemand'];
    riskRating = json['riskRating'];
    openingDPD = json ['openingDPD'];
    isCCReferred = json['isCCReferred'];
    dueDate = json['dueDate'];
    badDebtDate = json['badDebtDate'];
    lastEmiDate = json['lastEmiDate'];
    disposalLossAmount = json['disposalLossAmount'];
    dlDate = json['dlDate'];
    currentDPD = json['currentDPD'];
    accountStatus = json['accountStatus'];
    disposalLossDate = json['disposalLossDate'];
  }

  late String hpaNumber;
  late String firstName;
  late String? middleName;
  late String lastName;
  late String accountStatus;
  late double? overdueDemand;
  late double? currentDemand;
  late int riskRating;
  late int? openingDPD;
  late int? currentDPD;
  late bool isCCReferred;
  late int? dueDate;
  late int? badDebtDate;
  late int? lastEmiDate;
  late int? dlDate;
  late double? disposalLossAmount;
  late int? disposalLossDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['hpaNumber'] = hpaNumber;
    map['customerFirstName'] = firstName;
    map['customerMiddleName'] = middleName;
    map['customerLastName'] = lastName;
    map['overdueDemand'] = overdueDemand ?? 0.0;
    map['currentDemand'] = currentDemand ?? 0.0;
    map['riskRating'] = riskRating;
    map['openingDPD'] = openingDPD;
    map['isCCReferred'] = isCCReferred;
    map['dueDate'] = dueDate;
    map['badDebtDate'] = badDebtDate;
    map['lastEmiDate'] = lastEmiDate;
    map['disposalLossAmount'] = disposalLossAmount;
    map['dlDate'] = dlDate;
    map['currentDPD'] = currentDPD;
    map['accountStatus'] = accountStatus;
    map['disposalLossDate'] = disposalLossDate;
    return map;
  }

}