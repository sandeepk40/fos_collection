import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "fc_date_component_widget.dart";

class PTPDateWidget extends StatelessWidget {
  const PTPDateWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: Constants.kPadding20,
          right: Constants.kPadding20,
          top: Constants.kPadding20,
          bottom: Constants.kPadding10),
      child: FcDateComponentWidget(
        title: ((state.selectDispositionEntity?.name ?? "") == kFollowUp)
            ? kSelectFollowUpDate
            : kSelectPTPDate,
        selectedDate: state.date,
        dateOption: state.ptpDateList ?? [],
        onSelected: (selectedValue) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.date,
                date: selectedValue,
              ));
        },
      ),
    );
  }
}
