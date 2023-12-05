import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "landing_collections_response_model.g.dart";

@JsonSerializable()
class LandingCollectionsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late LandingCollectionsResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LandingCollectionsResponseModel(
      {required this.status,
        required this.data,
        this.errorCode,
        this.errorResponse});

  factory LandingCollectionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LandingCollectionsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$LandingCollectionsResponseModelToJson(this);
}

@JsonSerializable()
class LandingCollectionsResponseData {
  @JsonKey(name: "user")
  late LandingCollectionsUserData? userData;

  @JsonKey(name: "directReports", defaultValue: [])
  late List<String>? directReportsData;

  @JsonKey(name: "roles", defaultValue: [])
  late List<String>? rolesData;

  LandingCollectionsResponseData({
    required this.userData,
    required this.directReportsData,
    required this.rolesData,
  });

  factory LandingCollectionsResponseData.fromJson(Map<String, dynamic> json) =>
      _$LandingCollectionsResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$LandingCollectionsResponseDataToJson(this);
}

@JsonSerializable()
class LandingCollectionsUserData {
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

  LandingCollectionsUserData({
    required this.empCode,
    required this.name,
    required this.designationCode,
    required this.branchCode,
    required this.mailId,
    required this.mobileNo,
    required this.reportingTo,
    required this.verticalCode,
  });

  factory LandingCollectionsUserData.fromJson(Map<String, dynamic> json) =>
      _$LandingCollectionsUserDataFromJson(json);

  Map<String, dynamic> toJson() => _$LandingCollectionsUserDataToJson(this);
}
