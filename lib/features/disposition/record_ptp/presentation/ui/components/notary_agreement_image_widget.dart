import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class NotaryAgreementImageWidget extends StatelessWidget {
  const NotaryAgreementImageWidget(
      {super.key, required this.selectedNotaryAgreementImages});
  final List<XFile> selectedNotaryAgreementImages;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: Constants.kPadding16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding16),
          child: Divider(
            thickness: kValueOne,
            color: context.getColor(AppColor.primary_light_grey1),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: ImageCaptureWidget(
            title: context
                .dispositionAndDepositionLocalization.notaryAgreementText,
            subTitle: context.dispositionAndDepositionLocalization
                .captureAdditionalVehicleImagesText,
            toolTiptext: context.dispositionAndDepositionLocalization
                .acknowledgmentImageTooltipText,
            imageList: selectedNotaryAgreementImages,
            onCaptureSuccess: (imageList) {
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.notaryAgreement,
                    selectedNotaryAgreementImages: imageList,
                  ));
            },
            onImageDeleted: (imageList) {
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.notaryAgreement,
                    selectedNotaryAgreementImages: imageList,
                  ));
            },
          ),
        ),
      ],
    );
  }
}
