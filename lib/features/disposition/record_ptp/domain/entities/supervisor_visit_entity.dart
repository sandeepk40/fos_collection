import "package:equatable/equatable.dart";

class SuperVisorVisitEntity with EquatableMixin {
  SuperVisorVisitEntity({this.status});
  bool? status;

  @override
  List<Object?> get props => [status];
}
