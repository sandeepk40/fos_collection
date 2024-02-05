import "package:equatable/equatable.dart";
import "roll_rate_entity.dart";

class RollRatePageEntity with EquatableMixin {
  Map<String, List<RollRateEntity>?> pageData = {};

  RollRatePageEntity({
    required this.pageData,
  });

  @override
  List<Object?> get props => [pageData];
}
