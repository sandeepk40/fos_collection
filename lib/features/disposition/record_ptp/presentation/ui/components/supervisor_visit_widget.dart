import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";

class SuperVisorVisitWidget extends StatelessWidget {
  final bool? selectedSupervisorVisitStatus;
  final AppColor appColor;

  SuperVisorVisitWidget(
      {super.key,
      required this.selectedSupervisorVisitStatus,
      this.appColor = AppColor.secondary_blue});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: selectedSupervisorVisitStatus ?? false,
        activeColor: context.getColor(appColor),
        onChanged: (selectedValue) {
          context.read<RecordPtpBloc>().add(
                RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.supervisorVisit,
                  isSupervisorVisit: selectedValue,
                ),
              );
        },
      ),
      title: Text(
        kRequestSuperVisorVisit,
        style: AppFonts.georamaRegular14,
      ),
    );
  }
}
