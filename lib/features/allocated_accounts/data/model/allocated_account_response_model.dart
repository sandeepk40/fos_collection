class AllocatedAccountModel {
  late String loanAccountNumber;
  late String firstName;
  late String? middleName;
  late String? fatherName;
  late String lastName;
  late String accountStatus;
  late String? overdueDemand;
  late String? currentDemand;
  late String riskRating;
  late String? openingDPD;
  late String? currentDPD;
  late bool isCCReferred;
  late String? dueDate;
  late String? badDebtDate;
  late String? lastEmiDate;
  late String? dlDate;
  late String? disposalLossAmount;
  late String? disposalLossDate;

  AllocatedAccountModel({
    required this.loanAccountNumber,
    required this.firstName,
    this.middleName,
    this.fatherName,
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
    required this.accountStatus,
  });

  AllocatedAccountModel.fromJson(dynamic json) {
    loanAccountNumber = json['loanAccountNumber'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    fatherName = json['fatherName'];
    lastName = json['lastName'];
    overdueDemand = json['overdueDemand'];
    currentDemand = json['Current Demand'];
    riskRating = json['riskRating'];
    openingDPD = json['openingDPD'];
    isCCReferred = json['isCCReferred'];
    dueDate = json['dueData'];
    badDebtDate = json['badDebtDate'];
    lastEmiDate = json['lastEMIDate'];
    disposalLossAmount = json['disposalLossAmount'];
    dlDate = json['dlDate'];
    currentDPD = json['currentDPD'];
    accountStatus = json['accountStatus'];
    disposalLossDate = json['disposalLossDate'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['loanAccountNumber'] = loanAccountNumber;
    map['firstName'] = firstName;
    map['middleName'] = middleName;
    map['fatherName'] = fatherName;
    map['lastName'] = lastName;
    map['overdueDemand'] = overdueDemand ?? 0.0;
    map['Current Demand'] = currentDemand ?? 0.0;
    map['riskRating'] = riskRating;
    map['openingDPD'] = openingDPD;
    map['isCCReferred'] = isCCReferred;
    map['dueData'] = dueDate;
    map['badDebtDate'] = badDebtDate;
    map['lastEMIDate'] = lastEmiDate;
    map['disposalLossAmount'] = disposalLossAmount;
    map['dlDate'] = dlDate;
    map['currentDPD'] = currentDPD;
    map['accountStatus'] = accountStatus;
    map['disposalLossDate'] = disposalLossDate;
    return map;
  }
}
