import "package:equatable/equatable.dart";

class PaymentHistoryRequestModel with EquatableMixin {
  String hpaNumber;
  PaymentHistoryRequestModel({
    required this.hpaNumber,
  });

  @override
  List<Object?> get props => [hpaNumber];
}
