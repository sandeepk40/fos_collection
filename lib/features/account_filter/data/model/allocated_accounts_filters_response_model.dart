class AllocatedAccountsFiltersResponseModel {
  String? status;
  Data? data;

  AllocatedAccountsFiltersResponseModel({this.status, this.data});

  AllocatedAccountsFiltersResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<FilterData>? filterData;
  Data({this.filterData});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['filterData'] != null) {
      filterData = <FilterData>[];
      json['filterData'].forEach((v) {
        filterData!.add(FilterData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (filterData != null) {
      data['filterData'] = filterData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FilterData {
  String? type;
  List<String>? values;
  String? typeDisplayName;
  bool? multiSelect;
  int? displayOrder;

  FilterData(
      {this.type,
        this.values,
        this.typeDisplayName,
        this.multiSelect,
        this.displayOrder});

  FilterData.fromJson(Map<String, dynamic> json) {
    type = json['Type'];
    values = json['values'].cast<String>();
    typeDisplayName = json['TypeDisplayName'];
    multiSelect = json['multiSelect'];
    displayOrder = json['DisplayOrder'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Type'] = type;
    data['values'] = values;
    data['TypeDisplayName'] = typeDisplayName;
    data['multiSelect'] = multiSelect;
    data['DisplayOrder'] = displayOrder;
    return data;
  }
}

