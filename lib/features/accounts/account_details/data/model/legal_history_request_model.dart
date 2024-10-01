import "package:equatable/equatable.dart";

final class LegalHistoryRequestModel with EquatableMixin {
  String hpaNumber;
  String docSubType;
  String containerKey;

  LegalHistoryRequestModel(
      {required this.hpaNumber,
      required this.containerKey,
      required this.docSubType});

  @override
  List<Object?> get props => [hpaNumber, containerKey, docSubType];
}
