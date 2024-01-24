import "package:equatable/equatable.dart";

class MediaUploadEntity with EquatableMixin {
  MediaUploadEntity(
      {this.imageS3key = "", this.imageExtension = "", this.imageName = ""});
  String? imageS3key;
  String? imageExtension;
  String? imageName;

  @override
  List<Object?> get props => [imageS3key, imageExtension, imageName];

  Map<String, dynamic> toMap() {
    return {
      "s3Key": imageS3key,
      "extension": imageExtension,
      "name": imageName,
    };
  }
}



