import "package:equatable/equatable.dart";

import "disposition_history_field_data.dart";

class DispositionHistoryDetailsEntity with EquatableMixin {
  String hpaNumber;
  String modeOfContact;
  String createdDate;
  String disposition;
  String subDisposition;
  String personContacted;
  List<DispositionHistoryFieldData> fieldsData;

  DispositionHistoryDetailsEntity({
    required this.hpaNumber,
    required this.createdDate,
    required this.modeOfContact,
    required this.disposition,
    required this.subDisposition,
    required this.personContacted,
    required this.fieldsData,
  });

  @override
  List<Object?> get props => [
        hpaNumber,
        createdDate,
        modeOfContact,
        disposition,
        subDisposition,
        personContacted,
        fieldsData
      ];
}
