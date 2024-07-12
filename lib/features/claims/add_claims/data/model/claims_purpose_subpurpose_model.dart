class ClaimsPurposeSubPurposeMasterDataModel {
  String name;
  int code;
  List<ClaimsPurposeSubPurposeMasterDataModel>? children = [];
  double value;

  String? selectedChildName;

  ClaimsPurposeSubPurposeMasterDataModel({
    required this.name,
    this.children,
    required this.code,
    required this.value,
    this.selectedChildName,
  });
}
