import "package:equatable/equatable.dart";

final class AccountDetailsRequestModel with EquatableMixin {
  String hpaNumber;
  AccountDetailsRequestModel({
    required this.hpaNumber,
  });

  @override
  List<Object?> get props => [hpaNumber];
}
