import "package:equatable/equatable.dart";

class DispositionHistoryFieldEntity extends Equatable {
  String name;
  String createdDate;
  List<int> content;

  DispositionHistoryFieldEntity(
      {required this.createdDate, required this.name, required this.content});

  @override
  List<Object?> get props => [name, createdDate, content];
}
