import "package:equatable/equatable.dart";

class ParticipatingBankListsEntity with EquatableMixin {
  ParticipatingBankListsEntity({required this.data});
  String data;

  @override
  List<Object?> get props => [data];
}
