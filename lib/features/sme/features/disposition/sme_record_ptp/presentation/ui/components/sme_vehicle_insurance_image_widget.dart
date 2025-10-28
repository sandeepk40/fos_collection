import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeVehicleInsuranceImageWidget extends StatelessWidget {
  const SmeVehicleInsuranceImageWidget(
      {super.key, required this.selectedVehicleInsuranceImages});
  final List<XFile> selectedVehicleInsuranceImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: "Insurance",
        subTitle: context.dispositionAndDepositionLocalization
            .captureAdditionalVehicleImagesText,
        toolTiptext: context.dispositionAndDepositionLocalization
            .acknowledgmentImageTooltipText,
        imageList: selectedVehicleInsuranceImages,
        maxImagesCount: 1,
        isMultipleImageRequired: false,
        onCaptureSuccess: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleInsuranceImages,
                selectedVehicleInsuranceImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleInsuranceImages,
                selectedVehicleInsuranceImages: imageList,
              ));
        },
      ),
    );
  }
}
