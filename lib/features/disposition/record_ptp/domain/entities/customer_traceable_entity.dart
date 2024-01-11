import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class CustomerTraceableEntity with EquatableMixin {
  CustomerTraceableEntity({this.status});
  CustomerTraceableStatusTypes? status;

  @override
  List<Object?> get props => [status];
}
