import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../domain/entities/bank_branch_ack_pis_entity.dart";

class AddAckPisWidget extends StatelessWidget {
  AddAckPisWidget({
    super.key,
    required this.index,
    required this.ackPisEntity,
    required this.onAckPisSelection,
    required this.onAckPisDelete,
    this.deleteServerImageAction,
    this.deleteCardAction,
    this.deleteCardButtonRequired = true,
    this.isMandatory = true,
  });
  int index;
  AckPisEntity? ackPisEntity;
  Function(int)? deleteCardAction;
  Function(int)? deleteServerImageAction;
  Function(XFile) onAckPisSelection;
  Function onAckPisDelete;
  bool deleteCardButtonRequired;
  bool isMandatory;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: BankBranchDepositionWidgetKeys.ackSlip,
      children: [
        /*if (index != 0 && deleteCardButtonRequired)
          Padding(
            padding: const EdgeInsets.only(
                right: Constants.kSize10, top: Constants.kSize10),
            child: Row(
              children: [
                Spacer(),
                IconButton(
                  onPressed: () {
                    deleteCardAction?.call(index);
                  },
                  icon: Icon(
                    FOSIcons.delete,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: "deleteButton",
                  ),
                ),
              ],
            ),
          ),*/
        if (ackPisEntity?.acknowledgementSlip != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Constants.kSize20),
            child: Card(
              color: AppColors.primaryWhite,
              elevation: Constants.kElevation4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Constants.kSize15),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Padding(
                      padding: const EdgeInsets.only(left: Constants.kSize8),
                      child: RichText(
                        text: TextSpan(
                          text: context.dispositionAndDepositionLocalization
                              .acknowledgementSlipText,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                          children: <TextSpan>[
                            if (isMandatory)
                              TextSpan(
                                text: kStar,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: context
                                          .getColor(AppColor.dark_error_red),
                                    ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    contentPadding: EdgeInsets.zero,
                    trailing: kebabMenuButton(
                        key: GlobalKey(),
                        popList: [
                          context
                              .dispositionAndDepositionLocalization.deleteText
                        ],
                        onItemSelected: (value) {
                          deleteServerImageAction?.call(index);
                        }),
                  ),
                  Container(
                    width: double.infinity,
                    height: Constants.kSize128,
                    child: ClipRRect(
                      child: ackPisEntity?.acknowledgementSlip != null &&
                              ackPisEntity!.acknowledgementSlip!.isNotEmpty
                          ? Image.memory(
                              CommonUtils.convertBase64ToImage(
                                  ackPisEntity?.acknowledgementSlip ?? ""),
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              context.getAsset(AppAsset.no_data_found_img),
                              package: "dls",
                            ),
                    ),
                  ),
                  if (ackPisEntity?.acknowledgementSlipName?.isNotEmpty ??
                      false)
                    SizedBox(
                        height: Constants.kPadding40,
                        child: Center(
                          child: Text(
                            "${ackPisEntity?.acknowledgementSlipName}.png",
                            style: AppFonts.georamaRegular12,
                          ),
                        )),
                ],
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Constants.kSize20, vertical: Constants.kSize10),
            child: ImageCaptureWidget(
                // key: BankBranchDepositionWidgetKeys.ackSlip,
                title: context.dispositionAndDepositionLocalization
                    .acknowledgementSlipText,
                subTitle: "",
                isMultipleImageRequired: false,
                toolTiptext: context.dispositionAndDepositionLocalization
                    .acknowledgmentImageTooltipText,
                imageList: ackPisEntity?.selectedAckSlipImage != null
                    ? [ackPisEntity!.selectedAckSlipImage!]
                    : [],
                isImageMandatory: isMandatory,
                onCaptureSuccess: (imageList) {
                  onAckPisSelection(imageList.first);
                },
                onImageDeleted: (imageList) {
                  onAckPisDelete();
                },
                leadingTitleWidget: Padding(
                  padding: const EdgeInsets.only(left: Constants.kSize8),
                  child: RichText(
                    text: TextSpan(
                      text: context.dispositionAndDepositionLocalization
                          .acknowledgementSlipText,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      children: <TextSpan>[
                        if (isMandatory)
                          TextSpan(
                            text: kStar,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color:
                                      context.getColor(AppColor.dark_error_red),
                                ),
                          ),
                      ],
                    ),
                  ),
                ),
                contentPaddingTitleWidget: EdgeInsets.zero),
          )
      ],
    );
  }
}
