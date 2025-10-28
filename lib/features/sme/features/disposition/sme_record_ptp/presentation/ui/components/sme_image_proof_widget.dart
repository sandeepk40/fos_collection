import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeImageProofWidget extends StatelessWidget {
  const SmeImageProofWidget({super.key, required this.selectedProofOfImages});
  final List<XFile> selectedProofOfImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: context.dispositionAndDepositionLocalization.imageProofText,
        subTitle:
            context.collectionCommonLocalization.captureAdditionalImagesText,
        isCameraOnly: true,
        isImageMandatory: true,
        imageList: selectedProofOfImages,
        isMultipleImageRequired: false,
        maxImagesCount: 1,
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
      ),
    );
  }
}
