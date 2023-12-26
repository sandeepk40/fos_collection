import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class InsuranceClaimFormImageWidget extends StatelessWidget {
  const InsuranceClaimFormImageWidget({super.key, required this.state});

  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kInsuranceClaimForm,
        toolTiptext: kInsuranceImageToolTip,
        subTitle: kCaptureAdditionalImages,
        imageList: state.selectedInsuranceClaimFormImages,
        onCaptureSuccess: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
        onImageDeleted: (imageList) {
          context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.insuranceClaimFormImages,
                selectedInsuranceClaimFormImages: imageList,
              ));
        },
      ),
    );
  }
}
