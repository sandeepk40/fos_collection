import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "soa_res_model.g.dart";

@JsonSerializable()
class SOAResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late SOAResponseDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SOAResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SOAResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SOAResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SOAResponseModelToJson(this);
}

@JsonSerializable()
class SOAResponseDataModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "contractNo", defaultValue: "")
  late String? contractNo;

  @JsonKey(name: "fromDate", defaultValue: "")
  late String? fromDate;

  @JsonKey(name: "afcRate", defaultValue: "")
  late String? afcRate;

  @JsonKey(name: "generatedFrom", defaultValue: "")
  late String? generatedFrom;

  @JsonKey(name: "empcode", defaultValue: "")
  late String? empcode;

  @JsonKey(name: "dateOfGen", defaultValue: "")
  late String? dateOfGen;

  @JsonKey(name: "browser", defaultValue: "")
  late String? browser;

  @JsonKey(name: "ipAddress", defaultValue: "")
  late String? ipAddress;

  @JsonKey(name: "imageurl", defaultValue: "")
  late String? imageurl;

  @JsonKey(name: "signature", defaultValue: "")
  late String? signature;

  @JsonKey(name: "appn_no", defaultValue: "")
  String? appn_no;

  SOAResponseDataModel({
    required this.status,
    required this.contractNo,
    required this.fromDate,
    required this.afcRate,
    this.generatedFrom,
    this.empcode,
    this.dateOfGen,
    this.browser,
    this.ipAddress,
    this.imageurl,
    this.signature,
    this.appn_no,
  });

  factory SOAResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$SOAResponseDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$SOAResponseDataModelToJson(this);
}
