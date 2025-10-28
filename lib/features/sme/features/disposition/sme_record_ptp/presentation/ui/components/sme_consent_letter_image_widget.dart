import "package:dls/assets/constants.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeConsentLetterImageWidget extends StatelessWidget {
  const SmeConsentLetterImageWidget(
      {super.key, required this.selectedConsentLetterImages});
  final List<XFile> selectedConsentLetterImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        isImageMandatory: true,
        title: context.dispositionAndDepositionLocalization.consentLetter,
        subTitle:
            context.collectionCommonLocalization.captureAdditionalImagesText,
        toolTiptext: context.dispositionAndDepositionLocalization
            .acknowledgmentImageTooltipText,
        imageList: selectedConsentLetterImages,
        maxImagesCount: kSingleImageLength,
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.consentLetterImages,
                selectedConsentLetterImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.consentLetterImages,
                selectedConsentLetterImages: imageList,
              ));
        },
      ),
    );
  }
}
