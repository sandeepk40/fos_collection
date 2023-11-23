import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "allocated_accounts_filters_response_model.g.dart";

@JsonSerializable()
class AllocatedAccountsFiltersResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late AllocatedAccountFilterData? accountFilterData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AllocatedAccountsFiltersResponseModel({
    required this.status,
    required this.accountFilterData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory AllocatedAccountsFiltersResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$AllocatedAccountsFiltersResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AllocatedAccountsFiltersResponseModelToJson(this);
}

@JsonSerializable()
class AllocatedAccountFilterData {
  @JsonKey(name: "filterData", defaultValue: [])
  late List<FilterData>? filterData;

  AllocatedAccountFilterData({this.filterData});

  factory AllocatedAccountFilterData.fromJson(Map<String, dynamic> json) =>
      _$AllocatedAccountFilterDataFromJson(json);

  Map<String, dynamic> toJson() => _$AllocatedAccountFilterDataToJson(this);
}

@JsonSerializable()
class FilterData {
  @JsonKey(name: "Type", defaultValue: "")
  late String? type;
  @JsonKey(name: "values", defaultValue: [])
  late List<String>? values;
  @JsonKey(name: "TypeDisplayName", defaultValue: "")
  late String? typeDisplayName;
  @JsonKey(name: "multiSelect", defaultValue: false)
  late bool? multiSelect;
  @JsonKey(name: "DisplayOrder", defaultValue: 0)
  late int? displayOrder;

  FilterData(
      {this.type,
      this.values,
      this.typeDisplayName,
      this.multiSelect,
      this.displayOrder});

  factory FilterData.fromJson(Map<String, dynamic> json) =>
      _$FilterDataFromJson(json);

  Map<String, dynamic> toJson() => _$FilterDataToJson(this);
}
