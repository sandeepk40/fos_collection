import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeCollateralImageWidget extends StatelessWidget {
  const SmeCollateralImageWidget({super.key, required this.state});

  final SmeRecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: Constants.kPadding20,
          right: Constants.kPadding20,
          bottom: Constants.kPadding20),
      child: ImageCaptureWidget(
        isMultipleImageRequired: false,
        maxImagesCount: 1,
        title: context.dispositionAndDepositionLocalization.addImage,
        subTitle: "",
        isCameraOnly:
            state.recordPtpEntity?.selectModeOfContact == kVisit ? true : false,
        imageList: state.recordPtpEntity?.selectedVehicleImages ?? [],
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleImages,
                selectedVehicleImages: imageList,
              ));
        },
      ),
    );
  }
}
