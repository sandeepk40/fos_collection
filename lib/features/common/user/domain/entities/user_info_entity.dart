import "package:equatable/equatable.dart";

class UserInfoEntity with EquatableMixin {
  final String? empCode;
  final String? name;
  final String? designationCode;
  final String? branchCode;
  final String? emailId;
  final String? mobileNo;
  final UserRole? userRole;
  final UserType? userType;

  UserInfoEntity(
      {this.empCode,
      this.name,
      this.designationCode,
      this.branchCode,
      this.emailId,
      this.mobileNo,
      this.userRole = UserRole.businessAndCollections,
      this.userType = UserType.blm});

  UserInfoEntity copyWith(
      {String? name, UserRole? userRole, UserType? userType}) {
    return UserInfoEntity(
        empCode: empCode,
        name: name ?? this.name,
        designationCode: designationCode,
        branchCode: branchCode,
        emailId: emailId,
        mobileNo: mobileNo,
        userRole: userRole ?? this.userRole,
        userType: userType ?? this.userType);
  }

  @override
  List<Object?> get props => [
        empCode,
        name,
        designationCode,
        branchCode,
        emailId,
        mobileNo,
        userRole,
        userType
      ];
}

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
  bdm,
  bpl,
  b2w,
  rpv,
  rcv3,
  rtl
}

enum UserRole { businessAndCollections, collections, noAccess, none }
