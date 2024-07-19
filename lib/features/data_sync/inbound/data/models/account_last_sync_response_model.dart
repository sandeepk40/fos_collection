import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "account_last_sync_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class AccountLastSyncResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late AccountLastResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AccountLastSyncResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AccountLastSyncResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccountLastSyncResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountLastSyncResponseModelToJson(this);
}

@JsonSerializable()
class AccountLastResponseData {
  @JsonKey(name: "lastSyncTime", defaultValue: "")
  String? lastSyncTime;

  AccountLastResponseData({this.lastSyncTime});

  factory AccountLastResponseData.fromJson(Map<String, dynamic> json) =>
      _$AccountLastResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountLastResponseDataToJson(this);
}
