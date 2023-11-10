import "package:dls/widgets/drop_down/drop_down_summary_widget.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";

class RecordPtpTimeComponentWidget extends StatelessWidget {
  const RecordPtpTimeComponentWidget({
    super.key,
    this.onDropDownSelection,
    this.onEditableChange,
    required this.selectedDateTime,
    required this.selectedTime,
  });

  final void Function(String? val)? onDropDownSelection;
  final void Function(bool editable)? onEditableChange;
  final DateTime selectedDateTime;
  final String? selectedTime;

  @override
  Widget build(BuildContext context) {
    return DropDownSummaryWidget(
      dropdownItems: DateTimeHelper.generateTimeSlots(
          kStartTime, kEndTime, selectedDateTime),
      selectedOption: selectedTime ?? "",
      title: kTime,
      jsonKey: "",
      isEditable: true,
      onDropDownSelection: onDropDownSelection ?? (String? val) {},
      onEditableChange: onEditableChange ?? (bool value) {},
      isMandatory: false,
    );
  }
}
