import "package:equatable/equatable.dart";

class RepaymentScheduleRequestModel with EquatableMixin {
  String hpaNumber;
  RepaymentScheduleRequestModel({
    required this.hpaNumber,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [hpaNumber];
}
