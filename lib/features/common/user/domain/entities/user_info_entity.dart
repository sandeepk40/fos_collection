import "package:equatable/equatable.dart";

import "../../data/models/user_info_response_model.dart";

class UserInfoEntity with EquatableMixin {
  final String? empCode;
  final String? name;
  final String? designationCode;
  final String? branchCode;
  final String? verticalCode;
  final String? emailId;
  final String? mobileNo;
  final String? operationCategory;
  final UserRole? userRole;
  final UserType? userType;
  final bool? isConsentRequired;
  final UserAccessType? userAccessType;
  final List<Reportee>? reporteesList;
  final String? endDate;
  final String? active;

  UserInfoEntity(
      {this.empCode,
      this.name,
      this.designationCode,
      this.branchCode,
      this.emailId,
      this.verticalCode,
      this.isConsentRequired,
      this.operationCategory,
      this.mobileNo,
      this.userRole = UserRole.businessAndCollections,
      this.userType = UserType.blm,
      this.userAccessType = UserAccessType.fieldExecutive,
      this.reporteesList,
      this.endDate,
      this.active});

  UserInfoEntity copyWith(
      {String? name,
      UserRole? userRole,
      UserType? userType,
      UserAccessType? userAccessType,
      List<Reportee>? reporteesList}) {
    return UserInfoEntity(
      empCode: empCode,
      name: name ?? this.name,
      designationCode: designationCode,
      branchCode: branchCode,
      emailId: emailId,
      operationCategory: operationCategory,
      verticalCode: verticalCode,
      isConsentRequired: isConsentRequired,
      mobileNo: mobileNo,
      userRole: userRole ?? this.userRole,
      userType: userType ?? this.userType,
      userAccessType: userAccessType ?? this.userAccessType,
      reporteesList: reporteesList ?? this.reporteesList,
      endDate: endDate,
      active: active,
    );
  }

  bool isSupervisor() {
    switch (userAccessType) {
      case UserAccessType.fieldExecutive:
        return false;
      case UserAccessType.abmOrACM:
        return true;
      default:
        return false;
    }
  }

  bool get isUserHasLimitedAccess =>
      UserLimitedAccessVerticals.isUserVerticalHasLimitedAccess(verticalCode);

  @override
  List<Object?> get props => [
        empCode,
        name,
        designationCode,
        branchCode,
        emailId,
        mobileNo,
        userRole,
        userType,
        userAccessType,
        reporteesList,
        operationCategory,
        active,
        endDate,
      ];
}

enum UserAccessType { fieldExecutive, abmOrACM }

enum UserType {
  bau,
  bcv,
  bfe,
  blm,
  bre,
  bso,
  csb,
  chb,
  cnp,
  cbd,
  cas,
  cam,
  bdm,
  bpl,
  b2w,
  rpv,
  rcv,
  rtl,
  ccc,
  ldl,
  lgl,
  cmsmr,
  unavailable
}

enum UserRole {
  businessAndCollections,
  collections,
  smeCollections,
  noAccess,
  none
}

enum UserLimitedAccessVerticals {
  ccc("ccc"),
  cam("cam");

  const UserLimitedAccessVerticals(this.name);

  static bool isUserVerticalHasLimitedAccess(String? value) {
    for (UserLimitedAccessVerticals verticals
        in UserLimitedAccessVerticals.values) {
      if (verticals.name == value) {
        return true;
      }
    }
    return false; //by default
  }

  final String name;
}
