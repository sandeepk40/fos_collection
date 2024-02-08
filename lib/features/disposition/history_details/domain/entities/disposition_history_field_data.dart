import "package:equatable/equatable.dart";

import "disposition_history_field_entity.dart";

class DispositionHistoryFieldData extends Equatable {
  String title;
  dynamic? titleValue;
  List<DispositionHistoryFieldEntity>? attachmentEnity;

  DispositionHistoryFieldData(
      {required this.title, this.titleValue, this.attachmentEnity});

  @override
  List<Object?> get props => [title, titleValue, attachmentEnity];
}
