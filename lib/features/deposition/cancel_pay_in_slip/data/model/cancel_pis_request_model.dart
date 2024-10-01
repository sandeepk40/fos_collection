import "package:json_annotation/json_annotation.dart";
part "cancel_pis_request_model.g.dart";

@JsonSerializable()
class CancelPayInSlipRequestModel {
  @JsonKey(name: "pisNumbers")
  List<String>? pisNumbers;

  CancelPayInSlipRequestModel({this.pisNumbers});

  Map<String, dynamic> toJson() => _$CancelPayInSlipRequestModelToJson(this);
}
