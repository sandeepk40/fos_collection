import "package:equatable/equatable.dart";

class DispositionHistoryFieldEntity extends Equatable {
  String name;
  String createdDate;
  String documentVersionId;

  DispositionHistoryFieldEntity(
      {required this.createdDate,
      required this.name,
      required this.documentVersionId});

  @override
  List<Object?> get props => [name, createdDate, documentVersionId];
}
