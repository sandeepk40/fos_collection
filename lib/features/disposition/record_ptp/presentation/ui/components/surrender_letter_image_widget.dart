import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "image_capture_component.dart";

class SurrenderLetterImageWidget extends StatelessWidget {
  const SurrenderLetterImageWidget(
      {super.key,
      required this.selectedSurrenderLetterImages,
      this.showDivider = false});
  final List<XFile> selectedSurrenderLetterImages;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Visibility(
          visible: showDivider,
          child: Padding(
            padding: const EdgeInsets.only(
                left: Constants.kPadding16,
                right: Constants.kPadding16,
                top: Constants.kPadding16),
            child: Divider(
              thickness: kValueOne,
              color: context.getColor(AppColor.primary_light_grey1),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: ImageCaptureWidget(
            title: context
                .dispositionAndDepositionLocalization.uploadSurrenderLetter,
            toolTiptext: context.dispositionAndDepositionLocalization
                .acknowledgmentImageTooltipText,
            subTitle: context
                .collectionCommonLocalization.captureAdditionalImagesText,
            imageList: selectedSurrenderLetterImages,
            onCaptureSuccess: (imageList) {
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.surrenderLetterImages,
                    selectedSurrenderLetterImages: imageList,
                  ));
            },
            onImageDeleted: (imageList) {
              context.read<RecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.surrenderLetterImages,
                    selectedSurrenderLetterImages: imageList,
                  ));
            },
          ),
        ),
      ],
    );
  }
}
