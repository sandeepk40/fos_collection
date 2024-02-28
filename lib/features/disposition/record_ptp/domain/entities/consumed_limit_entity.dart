import "package:equatable/equatable.dart";

class ConsumedLimitEntity with EquatableMixin {
  ConsumedLimitEntity({this.totalConsumedLimit});
  int? totalConsumedLimit;

  @override
  List<Object?> get props => [totalConsumedLimit];
}
