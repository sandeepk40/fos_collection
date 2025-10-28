import "package:equatable/equatable.dart";

final class SmeAccountDetailsRequestModel with EquatableMixin {
  String hpaNumber;
  SmeAccountDetailsRequestModel({
    required this.hpaNumber,
  });

  @override
  List<Object?> get props => [hpaNumber];
}
