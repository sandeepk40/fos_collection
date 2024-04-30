import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part "generate_otp_request_model.g.dart";

@JsonSerializable()
class GenerateOtpRequestModel with EquatableMixin {
  @JsonKey(name: "ipaddress")
  String ipaddress;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "mobile")
  String mobile;

  GenerateOtpRequestModel({
    required this.ipaddress,
     this.email,
    required this.mobile,
  });

  factory GenerateOtpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateOtpRequestModelToJson(this);

  @override
  List<Object?> get props => [ipaddress, email, mobile];
}
