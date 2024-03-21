import "package:json_annotation/json_annotation.dart";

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

@JsonSerializable(explicitToJson: true)
class Reportee {
  String sapCode;
  String userName;

  Reportee({
    required this.sapCode,
    required this.userName
  });

  factory Reportee.fromJson(
      Map<String, dynamic> json) =>
      _$ReporteeFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReporteeToJson(this);
}