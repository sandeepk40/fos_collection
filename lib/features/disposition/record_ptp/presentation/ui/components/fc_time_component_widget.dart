import "package:dls/widgets/drop_down/drop_down_summary_widget.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";


class FcTimeComponentWidget extends StatelessWidget {
  const FcTimeComponentWidget({
    super.key,
    required this.selectedDateTime,
    required this.selectedTime,
    this.onDropDownSelection,
    this.onEditableChange,
  });

  final DateTime selectedDateTime;
  final String? selectedTime;
  final void Function(String? value)? onDropDownSelection;
  final void Function(bool editable)? onEditableChange;

  @override
  Widget build(BuildContext context) {
    return DropDownSummaryWidget(
      dropdownItems: DateTimeHelper.generateTimeSlots(
          kStartTime, kEndTime, selectedDateTime),
      selectedOption: selectedTime ?? "",
      title: context.dispositionAndDepositionLocalization.timeText,
      jsonKey: "",
      isEditable: true,
      onDropDownSelection: onDropDownSelection ?? (String? value) {},
      onEditableChange: onEditableChange ?? (bool value) {},
      isMandatory: false,
    );
  }
}
