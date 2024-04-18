import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "add_address_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class AddAddressResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AddAddressResponseModel({required this.status});

  factory AddAddressResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddAddressResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddAddressResponseModelToJson(this);
}
