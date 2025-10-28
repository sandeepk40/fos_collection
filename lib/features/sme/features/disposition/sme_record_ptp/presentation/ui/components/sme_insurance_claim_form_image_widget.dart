import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeInsuranceClaimFormImageWidget extends StatelessWidget {
  const SmeInsuranceClaimFormImageWidget(
      {super.key, required this.selectedInsuranceClaimFormImages});
  final List<XFile> selectedInsuranceClaimFormImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title:
            context.dispositionAndDepositionLocalization.insuranceClaimFormText,
        toolTiptext: context.dispositionAndDepositionLocalization
            .acknowledgmentImageTooltipText,
        subTitle:
            context.collectionCommonLocalization.captureAdditionalImagesText,
        isMultipleImageRequired: false,
        maxImagesCount: 1,
        imageList: selectedInsuranceClaimFormImages,
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
      ),
    );
  }
}
