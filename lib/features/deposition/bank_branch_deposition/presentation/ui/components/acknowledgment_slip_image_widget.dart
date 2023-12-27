import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";

class AcknowledgementSlipImageWidget extends StatelessWidget {
  const AcknowledgementSlipImageWidget(
      {super.key, required this.selectedAcknowledgementSlipImages});
  final List<XFile> selectedAcknowledgementSlipImages;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kAcknowledgementSlip,
        subTitle: "",
        toolTiptext: kAcknowledgementSlipTooltip,
        imageList: selectedAcknowledgementSlipImages,
        isImageMandatory: true,
        onCaptureSuccess: (imageList) {
          selectedAcknowledgementSlipImages.add(imageList.first);
        },
        onImageDeleted: (imageList) {},
      ),
    );
  }
}
