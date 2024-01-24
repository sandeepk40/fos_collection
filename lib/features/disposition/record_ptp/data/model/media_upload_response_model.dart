import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "media_upload_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class MediaUploadResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late MediaUploadResponseData? mediaUploadResponseData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MediaUploadResponseModel(
      {required this.status, required this.mediaUploadResponseData});

  factory MediaUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MediaUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MediaUploadResponseModelToJson(this);
}

@JsonSerializable()
class MediaUploadResponseData {
  @JsonKey(name: "extension", defaultValue: "")
  String? extension;

  @JsonKey(name: "name", defaultValue: "")
  String? name;

  @JsonKey(name: "size", defaultValue: "")
  String? size;

  @JsonKey(name: "content", defaultValue: "")
  String? content;

  @JsonKey(name: "s3Key", defaultValue: "")
  String? s3Key;

  MediaUploadResponseData(
      {this.extension, this.name, this.size, this.content, this.s3Key});

  factory MediaUploadResponseData.fromJson(Map<String, dynamic> json) =>
      _$MediaUploadResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$MediaUploadResponseDataToJson(this);
}
