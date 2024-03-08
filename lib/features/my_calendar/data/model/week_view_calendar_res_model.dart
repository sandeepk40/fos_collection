import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "week_view_calendar_res_model.g.dart";

@JsonSerializable()
class WeekViewCalendarRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: [])
  late List<WeekViewCalendarModel>? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  WeekViewCalendarRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory WeekViewCalendarRespModel.fromJson(Map<String, dynamic> json) =>
      _$WeekViewCalendarRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeekViewCalendarRespModelToJson(this);
}

@JsonSerializable()
class WeekViewCalendarModel {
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

  WeekViewCalendarModel({
    this.date,
    this.ptpCount,
    this.followupCount,
    this.cycleCount,
    this.total,
  });

  factory WeekViewCalendarModel.fromJson(Map<String, dynamic> json) =>
      _$WeekViewCalendarModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeekViewCalendarModelToJson(this);
}
