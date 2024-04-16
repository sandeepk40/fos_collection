import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part "re_generate_otp_request_model.g.dart";

@JsonSerializable()
class ReGenerateOtpRequestModel  with EquatableMixin  {
  @JsonKey(name: "ipaddress")
  String ipaddress;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "mobile")
  String mobile;

  ReGenerateOtpRequestModel({
    required this.ipaddress,
     this.email,
    required this.mobile,
  });

  factory ReGenerateOtpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ReGenerateOtpRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReGenerateOtpRequestModelToJson(this);

  @override
  List<Object?> get props => [ipaddress, email, mobile];
}