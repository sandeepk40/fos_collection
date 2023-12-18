import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "ptp_soa_res_model.g.dart";

@JsonSerializable()
class PtpSOAResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "contractNo")
  late String? hpaNo;

  @JsonKey(name: "fromDate")
  late String? fromDate;

  @JsonKey(name: "empcode")
  late String? empCode;

  @JsonKey(name: "dateOfGen")
  late String? dateOfGeneration;

  @JsonKey(name: "imageurl")
  late String? image;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;



  PtpSOAResponseModel({
    required this.status,
    required this.hpaNo,
    required this.empCode,
    required this.image,
    this.fromDate,
    this.dateOfGeneration,
    this.errorResponse
  });

  factory PtpSOAResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$PtpSOAResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PtpSOAResponseModelToJson(this);
}