import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/fc_date_component_widget.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmePTPDateWidget extends StatelessWidget {
  const SmePTPDateWidget(
      {super.key, this.dispositionName, this.date, this.ptpDateList});
  final String? dispositionName;
  final DateTime? date;
  final List<DateTime>? ptpDateList;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: Constants.kPadding20,
          right: Constants.kPadding20,
          top: Constants.kPadding20,
          bottom: Constants.kPadding10),
      child: FcDateComponentWidget(
        title: (dispositionName == kFollowUp)
            ? context
                .dispositionAndDepositionLocalization.selectFollowUpDateText
            : context.dispositionAndDepositionLocalization.selectPTPDateText,
        selectedDate: date,
        dateOption: ptpDateList ?? [],
        onSelected: (selectedValue) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.date,
                date: selectedValue,
              ));
        },
      ),
    );
  }
}
