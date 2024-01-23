import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class FIRImageCopyWidget extends StatelessWidget {
  const FIRImageCopyWidget({super.key, required this.selectedFIRImages});
  final List<XFile> selectedFIRImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: context.dispositionAndDepositionLocalization.firText,
        toolTiptext: context.dispositionAndDepositionLocalization.acceptableTooltipText,
        subTitle: context.collectionCommonLocalization.captureAdditionalImagesText,
        imageList: selectedFIRImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.firImages,
                selectedFIRImages: imageList,
              ));
        },
      ),
    );
  }
}
