import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/components/drodown_menu_widget.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "fc_time_component_widget.dart";

class TimeDropdownWidget extends StatelessWidget {
  const TimeDropdownWidget({super.key, this.selectedDate, this.selectedTime});
  final DateTime? selectedDate;
  final String? selectedTime;

  @override
  Widget build(BuildContext context) {
    List<String> timeSlots = DateTimeHelper.generateTimeSlots(
        kStartTime, kEndTime, selectedDate ?? DateTime.now());
    double controlWidth = MediaQuery.of(context).size.width - 80;
    return Column(
      children: [
        FcTimeComponentWidget(
          selectedDateTime: selectedDate ?? DateTime.now(),
          selectedTime: selectedTime,
          onDropDownSelection: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.time,
                  time: selectedValue,
                ));
          },
        ),

        DropdownMenuWidget(
            hintText: context.dispositionAndDepositionLocalization.timeText,
            // isMandatory: true,
            hasError: false,
            selectedItem: selectedTime,
            errorIcon: FOSIcons.error_icon,
            errorText: kRequiredFieldMsg,
            dropdownItems: timeSlots,
            width: controlWidth,
            onSelected: (String selectedValue) {
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.time,
                    time: selectedValue,
                  ));
            })
      ],
    );
  }
}
