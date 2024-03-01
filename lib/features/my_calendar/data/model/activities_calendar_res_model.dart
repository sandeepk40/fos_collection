import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "activities_calendar_res_model.g.dart";

@JsonSerializable()
class ActivitiesCalendarRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: [])
  late List<ActiivtyCalendarModel>? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ActivitiesCalendarRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ActivitiesCalendarRespModel.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesCalendarRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActivitiesCalendarRespModelToJson(this);
}

@JsonSerializable()
class ActiivtyCalendarModel {
  @JsonKey(name: "date", defaultValue: "")
  final String? date;

  @JsonKey(name: "ptpCount", defaultValue: 0)
  final int? ptpCount;

  @JsonKey(name: "followupCount", defaultValue: 0)
  final int? followupCount;

  @JsonKey(name: "cycleCount", defaultValue: 0)
  final int? cycleCount;

  @JsonKey(name: "total", defaultValue: 0)
  final int? total;

  ActiivtyCalendarModel({
    this.date,
    this.ptpCount,
    this.followupCount,
    this.cycleCount,
    this.total,
  });

  factory ActiivtyCalendarModel.fromJson(Map<String, dynamic> json) =>
      _$ActiivtyCalendarModelFromJson(json);

  Map<String, dynamic> toJson() => _$ActiivtyCalendarModelToJson(this);
}
