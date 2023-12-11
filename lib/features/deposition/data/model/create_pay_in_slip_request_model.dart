import "package:equatable/equatable.dart";

class CreatePayInSlipRequestModel extends Equatable {
  final String paymentMode;
  final List<int> paymentCollectionsIds;
  CreatePayInSlipRequestModel({
    required this.paymentMode,
    required this.paymentCollectionsIds,
  });

  @override
  List<Object?> get props => [paymentMode, paymentCollectionsIds];
}
