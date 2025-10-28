import "package:dls/assets/json_key.dart";
import "package:dls/widgets/text_field/outlined_text_field_date_picker_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeFollowUpDateCalenderWidget extends StatelessWidget {
  const SmeFollowUpDateCalenderWidget(
      {super.key,
      required this.calenderDate,
      required this.dispositionEntityName});
  final String? calenderDate;
  final String dispositionEntityName;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldDatePickerWidget(
      title: dispositionEntityName == kFollowUp
          ? context.dispositionAndDepositionLocalization.selectFollowUpDateText
          : context.dispositionAndDepositionLocalization.selectPTPDateText,
      subtitle: context.dispositionAndDepositionLocalization.subtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      value: calenderDate?.replaceAll("-", "/") ?? "",
      fieldRules: [],
      jsonKey: JsonKey.smeFollowUpDate.name,
      valRegex: "",
      onChanged: (String value) {
        context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.calenderDate,
              calenderDate: value,
            ));
      },
    );
  }
}
