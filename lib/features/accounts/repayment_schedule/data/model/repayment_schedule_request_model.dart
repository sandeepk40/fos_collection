import "package:equatable/equatable.dart";

final class RepaymentScheduleRequestModel with EquatableMixin {
  String hpaNumber;
  RepaymentScheduleRequestModel({
    required this.hpaNumber,
  });

  @override
  List<Object?> get props => [hpaNumber];
}
