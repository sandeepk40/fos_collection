import "package:json_annotation/json_annotation.dart";
part "submit_claims_request_model.g.dart";

@JsonSerializable()
class SubmitClaimsRequest {
  @JsonKey(name: "modeOfTravel", defaultValue: "")
  late String? modeOfTravel;

  @JsonKey(name: "visitPurpose", defaultValue: "")
  late String? visitPurpose;

  @JsonKey(name: "applicationId", defaultValue: "")
  late String? applicationId;

  @JsonKey(name: "customerName", defaultValue: "")
  late String? customerName;

  @JsonKey(name: "purposeCode", defaultValue: "0")
  late String? purposeCode;

  @JsonKey(name: "subPurposeCode", defaultValue: "0")
  late String? subPurposeCode;

  @JsonKey(name: "latitude", defaultValue: "")
  late String? latitude;

  @JsonKey(name: "longitude", defaultValue: "")
  late String? longitude;

  @JsonKey(name: "purpose", defaultValue: "")
  late String? purpose;

  @JsonKey(name: "subPurpose", defaultValue: "")
  late String? subPurpose;

  SubmitClaimsRequest(
      {this.modeOfTravel,
      this.latitude,
      this.longitude,
      this.visitPurpose,
      this.applicationId,
      this.customerName,
      this.purposeCode,
      this.subPurposeCode,
      this.purpose,
      this.subPurpose});

  factory SubmitClaimsRequest.fromJson(Map<String, dynamic> json) =>
      _$SubmitClaimsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitClaimsRequestToJson(this);
}
