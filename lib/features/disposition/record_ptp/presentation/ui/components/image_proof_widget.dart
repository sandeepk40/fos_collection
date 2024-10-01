import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class ImageProofWidget extends StatelessWidget {
  const ImageProofWidget({super.key, required this.selectedProofOfImages});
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
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.proofIfImages,
                selectedProofOfImages: imageList,
              ));
        },
      ),
    );
  }
}
