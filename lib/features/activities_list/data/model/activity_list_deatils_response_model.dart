import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "activity_list_deatils_response_model.g.dart";

@JsonSerializable()
class ActivityListDeatilsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<ActivityListData>? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ActivityListDeatilsResponseModel({
    required this.status,
    this.data,
    this.errorCode,
    this.errorResponse,
  });

  factory ActivityListDeatilsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$ActivityListDeatilsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ActivityListDeatilsResponseModelToJson(this);
}

@JsonSerializable()
class ActivityListData {
  late String loanAccountNumber;
  late String activity;
  late String timestamp;
  late String nextActionDate;

  ActivityListData({
    required this.loanAccountNumber,
    required this.activity,
    required this.timestamp,
    this.nextActionDate = "-",
  });

  factory ActivityListData.fromJson(Map<String, dynamic> json) =>
      _$ActivityListDataFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityListDataToJson(this);
}
