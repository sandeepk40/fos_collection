import "dart:typed_data";

import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "get_statcard_response_model.g.dart";

@JsonSerializable()
class GetStatCardResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late String? statCardData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  GetStatCardResponseModel({
    required this.status,
    required this.statCardData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory GetStatCardResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetStatCardResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStatCardResponseModelToJson(this);
}

// @JsonSerializable()
// class StatCardData {
//   @JsonKey(name: "data")
//   List<int>? statCardData;

//   StatCardData({this.statCardData});

//   factory StatCardData.fromJson(Map<String, dynamic> json) =>
//       _$StatCardDataFromJson(json);

//   Map<String, dynamic> toJson() => _$StatCardDataToJson(this);
// }
