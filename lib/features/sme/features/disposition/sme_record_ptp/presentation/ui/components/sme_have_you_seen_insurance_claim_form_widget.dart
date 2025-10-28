import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "sme_insurance_claim_form_image_widget.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/mode_of_contact_widget.dart";
import "../../bloc/sme_record_ptp_bloc.dart";



class SmeHaveYouSeenInsuranceClaimFormWidget extends StatelessWidget {
  const SmeHaveYouSeenInsuranceClaimFormWidget(
      {super.key,
        required this.selectedInsuranceClaimFormImages,
        this.selectedSeenInsuranceClaimOption});
  final String? selectedSeenInsuranceClaimOption;
  final List<XFile> selectedInsuranceClaimFormImages;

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
          title: context.dispositionAndDepositionLocalization
              .haveYouSeenTheInsuranceClaimFormText,
          titleTextStyle: AppFonts.georamaRegular14,
          isMandatory: true,
          radioOptions: [kYes, kNo],
          selectedOption: selectedSeenInsuranceClaimOption,
          onSelected: (selectedValue) {
            context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.haveSeenInsuranceClaimForm,
              selectHaveSeenInsuranceFormOption: selectedValue,
            ));
          },
        ),
        if (selectedSeenInsuranceClaimOption == kYes) ...[
          SmeInsuranceClaimFormImageWidget(
            selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages,
          )
        ],
      ],
    );
  }
}
