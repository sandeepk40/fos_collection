import "dart:typed_data";

import "package:equatable/equatable.dart";
import "dart:convert";

class AttachmentDownloadEntity extends Equatable {
  final String attachmentData;

  AttachmentDownloadEntity({
    required this.attachmentData,
  });

  AttachmentDownloadEntity copyWith({
    String? attachmentData,
  }) {
    return AttachmentDownloadEntity(
        attachmentData: attachmentData ?? this.attachmentData);
  }

  @override
  List<Object?> get props => [attachmentData];
}
