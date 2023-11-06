import "package:equatable/equatable.dart";

class AccountDetailsRequestModel with EquatableMixin {
  String hpaNumber;
  AccountDetailsRequestModel({
    required this.hpaNumber,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [hpaNumber];
}
