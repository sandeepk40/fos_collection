import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "mmfsl_branch_response_model.g.dart";

@JsonSerializable()
class MMFSLBranchResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late MMFSLBranchesResponseModel? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  MMFSLBranchResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory MMFSLBranchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MMFSLBranchResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MMFSLBranchResponseModelToJson(this);
}

@JsonSerializable()
class MMFSLBranchesResponseModel {
  @JsonKey(name: "branches")
  late List<MMFSLBranch>? branches;

  MMFSLBranchesResponseModel({
    this.branches,
  });

  factory MMFSLBranchesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MMFSLBranchesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MMFSLBranchesResponseModelToJson(this);
}

@JsonSerializable()
class MMFSLBranch {
  @JsonKey(name: "code", defaultValue: "")
  late String? code;

  @JsonKey(name: "name", defaultValue: "")
  late String? name;

  MMFSLBranch({
    this.code,
    this.name,
  });

  factory MMFSLBranch.fromJson(Map<String, dynamic> json) =>
      _$MMFSLBranchFromJson(json);

  Map<String, dynamic> toJson() => _$MMFSLBranchToJson(this);
}
