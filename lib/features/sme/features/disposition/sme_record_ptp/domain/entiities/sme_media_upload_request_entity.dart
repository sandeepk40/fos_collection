import "package:equatable/equatable.dart";

class SmeMediaUploadRequestEntity with EquatableMixin {
  SmeMediaUploadRequestEntity(
      {this.name = "",
      this.content = "",
      this.clusterId = "",
      this.hpa = "",
      this.index = ""});
  String? name;
  String? content;
  String? hpa;
  String? clusterId;
  String? index;

  @override
  List<Object?> get props => [hpa, name, clusterId, content, index];

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {
      "index": index ?? "",
      "imageName": name ?? "",
      "base64": content ?? "",
      "loanAccountNumber": hpa ?? "",
      "clusterId": clusterId ?? "",
    };
    return data;
  }
}
