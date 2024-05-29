import "package:json_annotation/json_annotation.dart";
part "isolated_network_config_model.g.dart";

@JsonSerializable()
class IsolatedNetworkConfigModel {
  final int databaseVersion;

  IsolatedNetworkConfigModel({
    required this.databaseVersion,
  });

  factory IsolatedNetworkConfigModel.fromJson(Map<String, dynamic> json) =>
      _$IsolatedNetworkConfigModelFromJson(json);

  Map<String, dynamic> toJson() => _$IsolatedNetworkConfigModelToJson(this);
}
