import "package:equatable/equatable.dart";

class ConsumedLimitEntity with EquatableMixin {
  ConsumedLimitEntity({this.totalConsumedLimit});
  String? totalConsumedLimit;

  @override
  List<Object?> get props => [totalConsumedLimit];
}
