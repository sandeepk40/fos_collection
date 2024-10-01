import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "mode_of_contact_widget.dart";
import "vehicle_image_widget.dart";
import "vehicle_with_widget.dart";

class HaveYouSeenVehicleWidget extends StatelessWidget {
  const HaveYouSeenVehicleWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        SizedBox(
          height: Constants.kPadding30,
        ),
        ModeOfContactWidget(
          title: context
              .dispositionAndDepositionLocalization.haveYouSeenTheVehicleText,
          titleTextStyle: AppFonts.georamaRegular14,
          isMandatory: true,
          radioOptions: [kYes, kNo],
          selectedOption: state.recordPtpEntity?.selectedVehicleSeenOption,
          onSelected: (selectedValue) {
            context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                  selectField: RecordPtpFieldSelect.haveYouSeen,
                  selectHaveSeenOption: selectedValue,
                ));
          },
        ),
        if (state.recordPtpEntity?.selectedVehicleSeenOption == kYes) ...[
          VehicleWithWidget(state: state),
          VehicleImageWidget(state: state)
        ],
      ],
    );
  }
}
