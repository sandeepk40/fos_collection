import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "fc_time_component_widget.dart";

class TimeDropdownWidget extends StatelessWidget {
  const TimeDropdownWidget({super.key, this.selectedDate, this.selectedTime});
  final DateTime? selectedDate;
  final String? selectedTime;

  @override
  Widget build(BuildContext context) {
    return FcTimeComponentWidget(
      selectedDateTime: selectedDate ?? DateTime.now(),
      selectedTime: selectedTime,
      onDropDownSelection: (selectedValue) {
        context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.time,
              time: selectedValue,
            ));
      },
    );
  }
}
