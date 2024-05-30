import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";

class AckPisEntity with EquatableMixin {
  AckPisEntity(
      {this.selectedAckSlipImage,
      this.acknowledgementSlip,
      this.acknowledgementSlipName,
      this.ackIndex});

  XFile? selectedAckSlipImage;
  String? acknowledgementSlip;
  String? acknowledgementSlipName;
  String? ackIndex;

  AckPisEntity copyWith(
      {XFile? selectedAckSlipImage,
      String? acknowledgementSlip,
      String? acknowledgementSlipName,
      String? ackIndex}) {
    return AckPisEntity(
      selectedAckSlipImage: selectedAckSlipImage ?? this.selectedAckSlipImage,
      acknowledgementSlip: acknowledgementSlip ?? this.acknowledgementSlip,
      ackIndex: ackIndex ?? this.ackIndex,
      acknowledgementSlipName:
          acknowledgementSlipName ?? this.acknowledgementSlipName,
    );
  }

  @override
  List<Object?> get props => [
        selectedAckSlipImage,
        acknowledgementSlip,
        acknowledgementSlipName,
        ackIndex
      ];
}
