import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "attachment_download_res_model.g.dart";

@JsonSerializable()
class AttachmentDownloadRespModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late AttachmentDataModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AttachmentDownloadRespModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AttachmentDownloadRespModel.fromJson(Map<String, dynamic> json) =>
      _$AttachmentDownloadRespModelFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentDownloadRespModelToJson(this);
}

@JsonSerializable()
class AttachmentDataModel {
  @JsonKey(name: "extension", defaultValue: "")
  final String? extension;

  @JsonKey(name: "name", defaultValue: "")
  final String? name;

  @JsonKey(name: "content", defaultValue: "")
  final String? content;

  AttachmentDataModel({
    this.extension,
    this.name,
    this.content,
  });

  factory AttachmentDataModel.fromJson(Map<String, dynamic> json) =>
      _$AttachmentDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentDataModelToJson(this);
}
