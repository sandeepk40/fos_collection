import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/app_strings.dart";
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
        title: kFIR,
        toolTiptext: kInsuranceImageToolTip,
        subTitle: kCaptureAdditionalImages,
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
