part of "attachments_bloc.dart";

enum AttachmentsDataStateStatus {
  fileCreated,
  none,
}

final class AttachmentsDataState extends Equatable {
  final AttachmentsDataStateStatus? status;
  final String? filePath;
  final String? filename;
  final List<int>? byteArray;

  const AttachmentsDataState({
    this.byteArray,
    this.status = AttachmentsDataStateStatus.none,
    this.filePath,
    this.filename,
  });

  AttachmentsDataState copyWith({
    AttachmentsDataStateStatus? status,
    String? filePath,
    String? filename,
    List<int>? byteArray,
  }) {
    return AttachmentsDataState(
      status: status ?? this.status,
      byteArray: byteArray ?? this.byteArray,
      filePath: filePath ?? this.filePath,
      filename: filename ?? this.filename,
    );
  }

  @override
  List<Object?> get props => [status, filePath, byteArray, filename];
}
