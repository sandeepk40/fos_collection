import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "../../../../common/latlong/data/model/lat_long_response_model.g.dart";

@JsonSerializable()
class LatLongResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late ResultData? resultData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LatLongResponseModel({
    required this.status,
    required this.resultData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LatLongResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LatLongResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LatLongResponseModelToJson(this);
}

@JsonSerializable()
class ResultData {
  @JsonKey(name: "results", defaultValue: [])
  late List<GeometryData>? results;

  ResultData({this.results});

  factory ResultData.fromJson(Map<String, dynamic> json) =>
      _$ResultDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResultDataToJson(this);
}

@JsonSerializable()
class GeometryData {
  @JsonKey(name: "geometry")
  late Geometry? geometry;

  GeometryData({this.geometry});

  factory GeometryData.fromJson(Map<String, dynamic> json) =>
      _$GeometryDataFromJson(json);

  Map<String, dynamic> toJson() => _$GeometryDataToJson(this);
}

@JsonSerializable()
class Geometry {
  @JsonKey(name: "location")
  late LocationData? location;

  Geometry({this.location});

  factory Geometry.fromJson(Map<String, dynamic> json) =>
      _$GeometryFromJson(json);

  Map<String, dynamic> toJson() => _$GeometryToJson(this);
}

@JsonSerializable()
class LocationData {
  @JsonKey(name: "lat", defaultValue: 0.0)
  late double? lat;

  @JsonKey(name: "lng", defaultValue: 0.0)
  late double? lng;

  LocationData({this.lat, this.lng});

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$LocationDataToJson(this);
}
