import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class GovtLetterImageWidget extends StatelessWidget {
  const GovtLetterImageWidget(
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
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.govtLetter,
                selectedGovtLetterImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.govtLetter,
                selectedGovtLetterImages: imageList,
              ));
        },
      ),
    );
  }
}
