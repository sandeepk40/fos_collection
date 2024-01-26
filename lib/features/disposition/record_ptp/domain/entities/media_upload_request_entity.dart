import "package:equatable/equatable.dart";

class MediaUploadRequestEntity with EquatableMixin {
  MediaUploadRequestEntity(
      {this.extension = "", this.name = "", this.size = "", this.content = ""});
  String? extension;
  String? name;
  String? size;
  String? content;

  @override
  List<Object?> get props => [extension, name, size, content];

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {
      "extension": extension ?? "",
      "name": name ?? "",
      "size": size ?? "",
      "content": content ?? "",
    };
    return data;
  }
}
