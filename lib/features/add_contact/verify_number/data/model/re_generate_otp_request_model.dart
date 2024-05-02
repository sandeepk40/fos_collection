import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part "re_generate_otp_request_model.g.dart";

@JsonSerializable()
class RegenerateOtpRequestModel  with EquatableMixin  {
  @JsonKey(name: "ipaddress")
  String ipaddress;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "mobile")
  String mobile;

  RegenerateOtpRequestModel({
    required this.ipaddress,
     this.email,
    required this.mobile,
  });

  factory RegenerateOtpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RegenerateOtpRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegenerateOtpRequestModelToJson(this);

  @override
  List<Object?> get props => [ipaddress, email, mobile];
}