import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "user_info_response_model.g.dart";

@JsonSerializable()
class UserInfoResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late UserInfoResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  UserInfoResponseModel(
      {required this.status,
      required this.data,
      this.errorCode,
      this.errorResponse});

  factory UserInfoResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoResponseModelToJson(this);
}

@JsonSerializable()
class UserInfoResponseData {
  @JsonKey(name: "user")
  late UserData? userData;

  @JsonKey(name: "directReportsWithName", defaultValue: [])
  late List<Reportee>? reporteesList;

  @JsonKey(name: "directReports", defaultValue: [])
  late List<String>? directReports;

  @JsonKey(name: "roles", defaultValue: [])
  late List<String>? rolesData;

  UserInfoResponseData({
    required this.userData,
    required this.reporteesList,
    required this.directReports,
    required this.rolesData,
  });

  factory UserInfoResponseData.fromJson(Map<String, dynamic> json) =>
      _$UserInfoResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoResponseDataToJson(this);
}

@JsonSerializable()
class Reportee {
  @JsonKey(name: "sapCode")
  String? sapCode;
  @JsonKey(name: "userName")
  String? userName;

  Reportee({
    this.sapCode,
    this.userName,
  });

  factory Reportee.fromJson(Map<String, dynamic> json) =>
      _$ReporteeFromJson(json);

  Map<String, dynamic> toJson() => _$ReporteeToJson(this);
}

@JsonSerializable()
class UserData {
  @JsonKey(name: "empCode", defaultValue: "")
  late String? empCode;
  @JsonKey(name: "name", defaultValue: "")
  late String? name;
  @JsonKey(name: "designationCode", defaultValue: "")
  late String? designationCode;
  @JsonKey(name: "branchCode", defaultValue: "")
  late String? branchCode;
  @JsonKey(name: "mailId", defaultValue: "")
  late String? mailId;
  @JsonKey(name: "mobileNo", defaultValue: "")
  late String? mobileNo;
  @JsonKey(name: "reportingTo", defaultValue: "")
  late String? reportingTo;
  @JsonKey(name: "verticalCode", defaultValue: "")
  late String? verticalCode;
  @JsonKey(name: "isConsentRequired", defaultValue: true)
  late bool? isConsentRequired;
  @JsonKey(name: "endDate", defaultValue: "")
  late String? endDate;
  @JsonKey(name: "active", defaultValue: "A")
  late String? active;
  @JsonKey(name: "operationCategory", defaultValue: "")
  late String? operationCategory;
  @JsonKey(name: "isLmsActive", defaultValue: false)
  late bool? isLmsActive;
  @JsonKey(name: "isFinoneActive", defaultValue: false)
  late bool? isFinoneActive;

  UserData({
    required this.empCode,
    required this.name,
    required this.designationCode,
    required this.branchCode,
    required this.mailId,
    required this.mobileNo,
    required this.reportingTo,
    required this.verticalCode,
    required this.operationCategory,
    required this.active,
    required this.endDate,
    required this.isConsentRequired,
    required this.isLmsActive,
    required this.isFinoneActive,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}
