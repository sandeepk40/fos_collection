import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeDeathCertificateImageWidget extends StatelessWidget {
  const SmeDeathCertificateImageWidget({super.key, required this.state});

  final SmeRecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: context
            .dispositionAndDepositionLocalization.captureDeathCertificatesText,
        subTitle: context.dispositionAndDepositionLocalization
            .captureAdditionalDeathCertificateImagesText,
        toolTiptext: context.dispositionAndDepositionLocalization
            .acknowledgmentImageTooltipText,
        isMultipleImageRequired: false,
        maxImagesCount: 1,
        // isCameraOnly:
        // recordPtpEntity?.selectModeOfContact == kVisit ? true : false,
        imageList: state.recordPtpEntity?.selectedDeathCertificateImages ?? [],
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.deathCertificateImages,
              selectedDeathCertificateImages: imageList
              // selectedVehicleImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
              selectField: RecordPtpFieldSelect.deathCertificateImages,
              selectedDeathCertificateImages: imageList));
        },
      ),
    );
  }
}
