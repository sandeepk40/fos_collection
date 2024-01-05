import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class SuperVisorVisitWidget extends StatelessWidget {
  SuperVisorVisitWidget(
      {super.key,
      required this.selectedSupervisorVisitStatus,
      this.disable = false});
  bool? selectedSupervisorVisitStatus;
  bool disable;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: disable,
      child: ListTile(
        leading: Checkbox(
          value: selectedSupervisorVisitStatus ?? false,
          activeColor: AppColors.secondaryBlue,
          onChanged: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.supervisorVisit,
                  isSupervisorVisit: selectedValue,
                ));
          },
        ),
        title: Text(
          kRequestSuperVisorVisit,
          style: AppFonts.georamaRegular14,
        ),
      ),
    );
  }
}
