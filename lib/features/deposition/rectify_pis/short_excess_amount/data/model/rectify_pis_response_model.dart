import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../../pis_details/data/model/pis_details_response_model.dart";
import "../../../../unbatched_deposition/data/model/deposition_response_model.dart";
part "rectify_pis_response_model.g.dart";

@JsonSerializable()
class RectifyPisResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late RectifyPisData? rectifyPisData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RectifyPisResponseModel({
    required this.status,
    required this.rectifyPisData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RectifyPisResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RectifyPisResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RectifyPisResponseModelToJson(this);
}

@JsonSerializable()
class RectifyPisData {
  @JsonKey(name: "unBatchedPayments")
  UnbatchedDepositionData? unbatchedPayments;

  @JsonKey(name: "pisDetails")
  List<PISData>? pisDetails;

  RectifyPisData({
    this.unbatchedPayments,
    this.pisDetails,
  });

  factory RectifyPisData.fromJson(Map<String, dynamic> json) =>
      _$RectifyPisDataFromJson(json);

  Map<String, dynamic> toJson() => _$RectifyPisDataToJson(this);
}
