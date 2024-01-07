import "package:equatable/equatable.dart";

class UserInfoEntity with EquatableMixin {
  final UserDataEntity? userDataEntity;
  final List<String>? directReportsDataEntity;
  final List<String>? rolesDataDataEntity;
  final bool? isOffline;
  final int? roleCount;

  UserInfoEntity(
      {this.userDataEntity,
      this.directReportsDataEntity,
      this.rolesDataDataEntity,
      this.isOffline,
      this.roleCount});

  UserInfoEntity copyWith(
      {UserDataEntity? userDataEntity,
      List<String>? directReportsDataEntity,
      List<String>? rolesDataDataEntity,
      bool? isOffline,
      int? roleCount}) {
    return UserInfoEntity(
        userDataEntity: userDataEntity ?? this.userDataEntity,
        directReportsDataEntity:
            directReportsDataEntity ?? this.directReportsDataEntity,
        rolesDataDataEntity: rolesDataDataEntity ?? this.rolesDataDataEntity,
        isOffline: isOffline ?? this.isOffline,
        roleCount: roleCount ?? this.roleCount);
  }

  @override
  List<Object?> get props => [
        userDataEntity,
        directReportsDataEntity,
        rolesDataDataEntity,
        isOffline,
        roleCount
      ];
}

class UserDataEntity with EquatableMixin {
  final String? empCode;
  final String? name;
  final String? designationCode;
  final String? branchCode;
  final String? mailId;
  final String? mobileNo;
  final String? verticalCode;

  UserDataEntity(
      {this.empCode,
      this.name,
      this.designationCode,
      this.branchCode,
      this.mailId,
      this.mobileNo,
      this.verticalCode});

  UserDataEntity copyWith({String? name, String? verticalCode}) {
    return UserDataEntity(
        empCode: empCode,
        name: name ?? this.name,
        designationCode: designationCode,
        branchCode: branchCode,
        mailId: mailId,
        mobileNo: mobileNo,
        verticalCode: verticalCode ?? this.verticalCode);
  }

  @override
  List<Object?> get props => [
        empCode,
        name,
        designationCode,
        branchCode,
        mailId,
        mobileNo,
        verticalCode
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
  b2w
}
enum UserRoles{
  businessCollections,collections,noAccess,none
}