import "package:dls/widgets/drop_down/drop_down_summary_widget.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";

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
      title: kTime,
      jsonKey: "",
      isEditable: true,
      onDropDownSelection: onDropDownSelection ?? (String? value) {},
      onEditableChange: onEditableChange ?? (bool value) {},
      isMandatory: false,
    );
  }
}
