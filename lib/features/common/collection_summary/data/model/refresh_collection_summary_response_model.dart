import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "refresh_collection_summary_response_model.g.dart";

@JsonSerializable()
class RefreshCollectionsSummaryResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RefreshCollectionsSummaryResponseModel({
    required this.status,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RefreshCollectionsSummaryResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$RefreshCollectionsSummaryResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RefreshCollectionsSummaryResponseModelToJson(this);
}
