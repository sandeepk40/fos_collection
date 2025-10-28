import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeGovtLetterImageWidget extends StatelessWidget {
  const SmeGovtLetterImageWidget(
      {super.key, required this.selectedGovtLetterImages});
  final List<XFile> selectedGovtLetterImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: context
            .dispositionAndDepositionLocalization.govtLetterForVehicleSeizeText,
        subTitle: context.dispositionAndDepositionLocalization
            .captureAdditionalVehicleImagesText,
        toolTiptext: context.dispositionAndDepositionLocalization
            .acknowledgmentImageTooltipText,
        imageList: selectedGovtLetterImages,
        maxImagesCount: kSingleImageLength,
        isMultipleImageRequired: false,
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.govtLetter,
                selectedGovtLetterImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.govtLetter,
                selectedGovtLetterImages: imageList,
              ));
        },
      ),
    );
  }
}
