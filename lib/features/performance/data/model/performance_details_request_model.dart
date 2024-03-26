import "package:json_annotation/json_annotation.dart";

import "../../../common/user/data/models/user_info_response_model.dart";

part "performance_details_request_model.g.dart";

@JsonSerializable(explicitToJson: true)
class PerformanceDetailsRequestModel {
  List<Reportee>? reportees;

  PerformanceDetailsRequestModel({
    this.reportees
  });

  factory PerformanceDetailsRequestModel.fromJson(
      Map<String, dynamic> json) =>
      _$PerformanceDetailsRequestModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PerformanceDetailsRequestModelToJson(this);
}
