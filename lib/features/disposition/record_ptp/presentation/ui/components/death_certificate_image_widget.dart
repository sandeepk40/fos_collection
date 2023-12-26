import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class DeathCertificateImageWidget extends StatelessWidget {
  const DeathCertificateImageWidget(
      {super.key, required this.selectedDeathCertificateImages});
  final List<XFile> selectedDeathCertificateImages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kDeathCertificate,
        subTitle: kCaptureAdditionalImages,
        toolTiptext: kInsuranceImageToolTip,
        imageList: selectedDeathCertificateImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.deathCertificateImages,
                selectedDeathCertificateImages: imageList,
              ));
        },
      ),
    );
  }
}
