import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "linked_loan_filter_response_model.g.dart";

@JsonSerializable()
class LinkedLoanFiltersResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data", defaultValue: [])
  late List<FilterData>? filterData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LinkedLoanFiltersResponseModel({
    required this.status,
    required this.filterData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LinkedLoanFiltersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanFiltersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanFiltersResponseModelToJson(this);
}

@JsonSerializable()
class LinkedLoanFilterData {
  @JsonKey(name: "filterData", defaultValue: [])
  late List<FilterData>? filterData;

  LinkedLoanFilterData({this.filterData});

  factory LinkedLoanFilterData.fromJson(Map<String, dynamic> json) =>
      _$LinkedLoanFilterDataFromJson(json);

  Map<String, dynamic> toJson() => _$LinkedLoanFilterDataToJson(this);
}

@JsonSerializable()
class FilterData {
  @JsonKey(name: "type", defaultValue: "")
  late String? type;
  @JsonKey(name: "values", defaultValue: [])
  late List<String>? values;
  @JsonKey(name: "displayName", defaultValue: "")
  late String? typeDisplayName;
  @JsonKey(name: "multiSelect", defaultValue: false)
  late bool? multiSelect;
  @JsonKey(name: "displayOrder", defaultValue: 0)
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
