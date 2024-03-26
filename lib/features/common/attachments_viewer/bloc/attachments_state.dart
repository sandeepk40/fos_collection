part of "attachments_bloc.dart";

enum AttachmentsDataStateStatus {
  fileCreated,
  none,
}

class AttachmentsDataState extends Equatable {
  final AttachmentsDataStateStatus? status;
  final String? filePath;
  final List<int>? byteArray;

  const AttachmentsDataState(
      {this.byteArray,
      this.status = AttachmentsDataStateStatus.none,
      this.filePath});

  AttachmentsDataState copyWith({
    AttachmentsDataStateStatus? status,
    String? filePath,
    List<int>? byteArray,
  }) {
    return AttachmentsDataState(
      status: status ?? this.status,
      byteArray: byteArray ?? this.byteArray,
      filePath: filePath ?? this.filePath,
    );
  }

  @override
  List<Object?> get props => [status, filePath, byteArray];
}
