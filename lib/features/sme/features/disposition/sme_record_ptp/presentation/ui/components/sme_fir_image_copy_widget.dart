import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../disposition/record_ptp/domain/entities/record_ptp_enums.dart";
import "../../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../bloc/sme_record_ptp_bloc.dart";

class SmeFIRImageCopyWidget extends StatelessWidget {
  const SmeFIRImageCopyWidget(
      {super.key, required this.selectedFIRImages, this.showDivider = false});
  final List<XFile> selectedFIRImages;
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
            title: context.dispositionAndDepositionLocalization.firText,
            toolTiptext: context.dispositionAndDepositionLocalization
                .acknowledgmentImageTooltipText,
            subTitle: context
                .collectionCommonLocalization.captureAdditionalImagesText,
            imageList: selectedFIRImages,
            maxImagesCount: 1,
            isMultipleImageRequired: false,
            onCaptureSuccess: (imageList) {
              context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.firImages,
                    selectedFIRImages: imageList,
                  ));
            },
            onImageDeleted: (imageList) {
              context.read<SmeRecordPtpBloc>().add(RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.firImages,
                    selectedFIRImages: imageList,
                  ));
            },
          ),
        ),
      ],
    );
  }
}
