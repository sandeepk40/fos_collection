import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class MedicalReportImageWidget extends StatelessWidget {
  const MedicalReportImageWidget(
      {super.key, required this.selectedMedicalReportImages});
  final List<XFile> selectedMedicalReportImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: context.dispositionAndDepositionLocalization.medicalReportText,
        subTitle: context.dispositionAndDepositionLocalization
            .captureAdditionalVehicleImagesText,
        toolTiptext:
        context.dispositionAndDepositionLocalization.acceptableTooltipText,
        imageList: selectedMedicalReportImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
            selectField: RecordPtpFieldSelect.medicalReports,
            selectedVehicleInsuranceImages: imageList,
          ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
            selectField: RecordPtpFieldSelect.medicalReports,
            selectedVehicleInsuranceImages: imageList,
          ));
        },
      ),
    );
  }
}
