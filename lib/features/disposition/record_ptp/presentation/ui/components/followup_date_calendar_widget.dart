import "package:dls/assets/json_key.dart";
import "package:dls/widgets/text_field/outlined_text_field_date_picker_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class FollowUpDateCalenderWidget extends StatelessWidget {
  const FollowUpDateCalenderWidget({super.key, required this.calenderDate});
  final String? calenderDate;

  @override
  Widget build(BuildContext context) {
    return OutlinedTextFieldDatePickerWidget(
      title:
          context.dispositionAndDepositionLocalization.selectFollowUpDateText,
      subtitle: context.dispositionAndDepositionLocalization.subtitleText,
      isMandatory: true,
      isEditable: true,
      fieldLength: 12,
      value: calenderDate?.replaceAll("-", "/") ?? "",
      fieldRules: [],
      jsonKey: JsonKey.followUpDate.name,
      valRegex: "",
      onChanged: (String value) {
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.calenderDate,
              calenderDate: value,
            ));
      },
    );
  }
}
