part of "attachments_bloc.dart";

@immutable
abstract class AttachmentsEvent {}

class CreateFileEvent extends AttachmentsEvent {
  final List<int> byteData;
  final String base64Data;
  final FileType fileType;
  final String fileName;

  CreateFileEvent(
      {required this.base64Data,
      required this.byteData,
      required this.fileName,
      required this.fileType});
}

class DeletFileEvent extends AttachmentsEvent {
  final String filePath;

  DeletFileEvent(this.filePath);
}
