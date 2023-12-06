import "package:equatable/equatable.dart";

class LandingCollectionsEntity with EquatableMixin {
  final LandingCollectionsUserDataEntity? userDataEntity;
  final List<String>? directReportsDataEntity;
  final List<String>? rolesDataDataEntity;
  final bool? isOffline;
  final int? roleCount;

  LandingCollectionsEntity(
      {this.userDataEntity,
      this.directReportsDataEntity,
      this.rolesDataDataEntity,
      this.isOffline,
      this.roleCount});

  LandingCollectionsEntity copyWith(
      {LandingCollectionsUserDataEntity? userDataEntity,
      List<String>? directReportsDataEntity,
      List<String>? rolesDataDataEntity,
      bool? isOffline,
      int? roleCount}) {
    return LandingCollectionsEntity(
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
