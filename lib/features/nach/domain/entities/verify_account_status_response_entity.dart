import "package:equatable/equatable.dart";

import "../../../common/master_config.dart";
import "../../nach_constants.dart";
import "nach_enums.dart";

class VerifyBankAccountStatusResponseEntity with EquatableMixin {
  VerifyBankAccountStatusResponseEntity({
    this.statusAsPerSource,
    this.accountName,
    this.accountNumber,
    this.score,
    this.result,
    this.errorMessage,
  });
  String? statusAsPerSource;
  String? accountNumber;
  String? accountName;
  double? score;
  bool? result;
  String? errorMessage;

  @override
  List<Object?> get props => [
        statusAsPerSource,
        accountNumber,
        accountName,
        score,
        result,
        errorMessage
      ];

  PennyDropNameMatchingType? getPennyDropNameMatchCase() {
    List<PennyDropAndNameMatchingEntity> nameMatchingEntity =
        MasterConfig.dataConfig.pennyDropNameMatchingEntities;
    if (score != null) {
      double actualScore = (score! * 100);
      for (var index = 0; index < nameMatchingEntity.length; index++) {
        if (actualScore >= nameMatchingEntity[index].lowerLimit &&
            actualScore <= nameMatchingEntity[index].higherLimit) {
          switch (nameMatchingEntity[index].nameMatchRange) {
            case NACHConstants.kAbove80:
              return PennyDropNameMatchingType.above80;
            case NACHConstants.kBetween60To80:
            //return PennyDropNameMatchingType.between60To80; //TODO:- Disabling due to SCAN NACH stories are blocked.Please enable once Scan NACH are active.
            case NACHConstants.kBelow60:
              return PennyDropNameMatchingType.below60;
            default:
              return PennyDropNameMatchingType.none;
          }
        }
      }
    }
    return PennyDropNameMatchingType.none;
  }
}
