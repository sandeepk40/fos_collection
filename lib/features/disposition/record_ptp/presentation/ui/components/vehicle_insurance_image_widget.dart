import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class VehicleInsuranceImageWidget extends StatelessWidget {
  const VehicleInsuranceImageWidget(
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
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleInsuranceImages,
                selectedVehicleInsuranceImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.vehicleInsuranceImages,
                selectedVehicleInsuranceImages: imageList,
              ));
        },
      ),
    );
  }
}
