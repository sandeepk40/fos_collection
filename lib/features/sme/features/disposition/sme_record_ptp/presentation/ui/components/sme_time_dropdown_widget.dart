import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_menu_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeTimeDropdownWidget extends StatelessWidget {
  const SmeTimeDropdownWidget(
      {super.key, this.selectedDate, this.selectedTime});
  final DateTime? selectedDate;
  final String? selectedTime;

  @override
  Widget build(BuildContext context) {
    List<String> timeSlots = DateTimeHelper.generateTimeSlots(
        kStartTime, kEndTime, selectedDate ?? DateTime.now());
    return Container(
        padding: EdgeInsets.only(
          top: Constants.kPadding10,
        ),
        child: DropdownMenuWidget(
          hintText: context.dispositionAndDepositionLocalization.timeText,
          selectedItem: selectedTime,
          errorIcon: FOSIcons.error_icon,
          errorText: kRequiredFieldMsg,
          dropdownItems: timeSlots,
          width: CommonUtils.getDropDownWidth(context),
          onSelected: (String selectedValue) {
            context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.time,
                  time: selectedValue,
                ));
          },
        ));
  }
}
