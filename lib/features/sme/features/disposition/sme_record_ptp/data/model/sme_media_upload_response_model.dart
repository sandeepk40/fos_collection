import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "sme_media_upload_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class SmeMediaUploadResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late MediaUploadResponseData? mediaUploadResponseData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SmeMediaUploadResponseModel(
      {required this.status, required this.mediaUploadResponseData});

  factory SmeMediaUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SmeMediaUploadResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmeMediaUploadResponseModelToJson(this);
}

@JsonSerializable()
class MediaUploadResponseData {
  @JsonKey(name: "docId", defaultValue: "")
  String? docId;

  MediaUploadResponseData({this.docId});

  factory MediaUploadResponseData.fromJson(Map<String, dynamic> json) =>
      _$MediaUploadResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$MediaUploadResponseDataToJson(this);
}
