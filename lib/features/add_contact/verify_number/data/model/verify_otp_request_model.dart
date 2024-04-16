import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part "verify_otp_request_model.g.dart";

@JsonSerializable()
class VerifyOtpRequestModel with EquatableMixin {
  @JsonKey(name: "ipaddress")
  String ipaddress;
  @JsonKey(name: "otp")
  String otp;
  @JsonKey(name: "mobile")
  String mobile;

  VerifyOtpRequestModel({
    required this.ipaddress,
    required this.otp,
    required this.mobile,
  });

  factory VerifyOtpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpRequestModelToJson(this);

  @override
  List<Object?> get props => [ipaddress, otp, mobile];


}