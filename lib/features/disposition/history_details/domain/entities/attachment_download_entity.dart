import "dart:typed_data";

import "package:equatable/equatable.dart";
import "dart:convert";

class AttachmentDownloadEntity extends Equatable {
  final Uint8List attachmentData;

  AttachmentDownloadEntity({
    required this.attachmentData,
  });

  AttachmentDownloadEntity copyWith({
    Uint8List? attachmentData,
  }) {
    return AttachmentDownloadEntity(
        attachmentData: attachmentData ?? this.attachmentData);
  }

  String convertStatCardToBase64() {
    return base64.encode(attachmentData);
  }

  @override
  List<Object?> get props => [attachmentData];
}
