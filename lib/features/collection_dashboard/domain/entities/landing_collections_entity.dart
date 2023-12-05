import "package:equatable/equatable.dart";

class LandingCollectionsEntity with EquatableMixin {
  final LandingCollectionsUserDataEntity? userDataEntity;
  final List<String>? directReportsDataEntity;
  final List<String>? rolesDataDataEntity;
  final String? title;
  final int? roleCount;

  LandingCollectionsEntity(
      {this.userDataEntity,
      this.directReportsDataEntity,
      this.rolesDataDataEntity,
      this.title,
      this.roleCount});

  LandingCollectionsEntity copyWith(
      {LandingCollectionsUserDataEntity? userDataEntity,
      List<String>? directReportsDataEntity,
      List<String>? rolesDataDataEntity,
      String? title,
      int? roleCount}) {
    return LandingCollectionsEntity(
        userDataEntity: userDataEntity ?? this.userDataEntity,
        directReportsDataEntity:
            directReportsDataEntity ?? this.directReportsDataEntity,
        rolesDataDataEntity: rolesDataDataEntity ?? this.rolesDataDataEntity,
        title: title ?? this.title,
        roleCount: roleCount ?? this.roleCount);
  }

  @override
  List<Object?> get props => [
        userDataEntity,
        directReportsDataEntity,
        rolesDataDataEntity,
        title,
        roleCount
      ];
}

class LandingCollectionsUserDataEntity with EquatableMixin {
  final String? empCode;
  final String? name;
  final String? designationCode;
  final String? branchCode;
  final String? mailId;
  final String? mobileNo;
  final String? reportingTo;
  final String? verticalCode;

  LandingCollectionsUserDataEntity(
      {this.empCode,
      this.name,
      this.designationCode,
      this.branchCode,
      this.mailId,
      this.mobileNo,
      this.reportingTo,
      this.verticalCode});

  LandingCollectionsUserDataEntity copyWith({String? name}) {
    return LandingCollectionsUserDataEntity(
        empCode: empCode,
        name: name ?? this.name,
        designationCode: designationCode,
        branchCode: branchCode,
        mailId: mailId,
        mobileNo: mobileNo,
        reportingTo: reportingTo,
        verticalCode: verticalCode);
  }

  @override
  List<Object?> get props => [
        empCode,
        name,
        designationCode,
        branchCode,
        mailId,
        mobileNo,
        reportingTo,
        verticalCode
      ];
}
