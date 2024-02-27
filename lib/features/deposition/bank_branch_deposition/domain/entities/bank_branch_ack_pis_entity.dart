import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";

import "mapped_bank_detail_entity.dart";

class BankBranchAckPisEntity with EquatableMixin {
  BankBranchAckPisEntity({
    this.selectedMappedBankDetailEntity,
    this.selectedAckSlipImage,
    this.acknowledgementSlip,
    this.acknowledgementSlipName,
  });

  MappedBankDetailEntity? selectedMappedBankDetailEntity;
  XFile? selectedAckSlipImage;
  String? acknowledgementSlip;
  String? acknowledgementSlipName;

  BankBranchAckPisEntity copyWith({
    MappedBankDetailEntity? selectedMappedBankDetailEntity,
    XFile? selectedAckSlipImage,
    String? acknowledgementSlip,
    String? acknowledgementSlipName,
  }) {
    return BankBranchAckPisEntity(
      selectedMappedBankDetailEntity:
          selectedMappedBankDetailEntity ?? this.selectedMappedBankDetailEntity,
      selectedAckSlipImage: selectedAckSlipImage ?? this.selectedAckSlipImage,
      acknowledgementSlip: acknowledgementSlip ?? this.acknowledgementSlip,
      acknowledgementSlipName:
          acknowledgementSlipName ?? this.acknowledgementSlipName,
    );
  }

  @override
  List<Object?> get props => [
        selectedMappedBankDetailEntity,
        selectedAckSlipImage,
        acknowledgementSlip,
        acknowledgementSlipName,
      ];
}
