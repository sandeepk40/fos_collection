import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class SuperVisorVisitEntity with EquatableMixin {
  SuperVisorVisitEntity({this.status});
  SuperVisorVisitStatusTypes? status;

  @override
  List<Object?> get props => [status];
}
