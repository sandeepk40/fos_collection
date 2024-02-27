import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../domain/entities/bank_branch_ack_pis_entity.dart";
import "../../../domain/entities/mapped_bank_detail_entity.dart";

class AddBankBranchAckPisWidget extends StatelessWidget {
  AddBankBranchAckPisWidget({
    super.key,
    required this.index,
    required this.listBankDetails,
    required this.selectedBankBranchAckPisEntity,
    required this.onBankBranchSelection,
    required this.onAckPisSelection,
    required this.onAckPisDelete,
    required this.deleteCardAction,
    this.deleteServerImageAction,
  });
  int index;
  List<MappedBankDetailEntity> listBankDetails;
  BankBranchAckPisEntity? selectedBankBranchAckPisEntity;
  Function(int) deleteCardAction;
  Function(int)? deleteServerImageAction;
  Function(MappedBankDetailEntity?) onBankBranchSelection;
  Function(XFile) onAckPisSelection;
  Function onAckPisDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (index != 0)
          Padding(
            padding: const EdgeInsets.only(
                right: Constants.kSize10, top: Constants.kSize10),
            child: Row(
              children: [
                Spacer(),
                IconButton(
                  onPressed: () {
                    deleteCardAction.call(index);
                  },
                  icon: Icon(
                    FOSIcons.delete,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: "deleteButton",
                  ),
                ),
              ],
            ),
          ),
        DropdownWidget(
          dropdownItems:
              listBankDetails.map((e) => e.branchName ?? "").toList(),
          selectedItem: selectedBankBranchAckPisEntity
                  ?.selectedMappedBankDetailEntity?.branchName ??
              "",
          labelText:
              context.dispositionAndDepositionLocalization.bankAccountText,
          jsonKey: "FC_BankAccount",
          isEditable: true,
          isRemoveFloatingOverlay: true,
          onDropDownSelection: (String? value) {
            onBankBranchSelection(
                listBankDetails.firstWhere((e) => e.branchName == value));
          },
          isMandatory: true,
        ),
        const SizedBox(height: Constants.kSize12),
        if (selectedBankBranchAckPisEntity?.acknowledgementSlip != null)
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
                      child:
                          selectedBankBranchAckPisEntity?.acknowledgementSlip !=
                                      null &&
                                  selectedBankBranchAckPisEntity!
                                      .acknowledgementSlip!.isNotEmpty
                              ? Image.memory(
                                  CommonUtils.convertBase64ToImage(
                                      selectedBankBranchAckPisEntity
                                              ?.acknowledgementSlip ??
                                          ""),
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
                  if (selectedBankBranchAckPisEntity
                          ?.acknowledgementSlipName?.isNotEmpty ??
                      false)
                    SizedBox(
                        height: Constants.kPadding40,
                        child: Center(
                          child: Text(
                            "${selectedBankBranchAckPisEntity?.acknowledgementSlipName}.png",
                            style: AppFonts.georamaRegular12,
                          ),
                        )),
                ],
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Constants.kSize20),
            child: ImageCaptureWidget(
                key: BankBranchDepositionWidgetKeys.ackSlip,
                title: context.dispositionAndDepositionLocalization
                    .acknowledgementSlipText,
                subTitle: "",
                isMultipleImageRequired: false,
                toolTiptext: context.dispositionAndDepositionLocalization
                    .acknowledgmentImageTooltipText,
                imageList: selectedBankBranchAckPisEntity
                            ?.selectedAckSlipImage !=
                        null
                    ? [selectedBankBranchAckPisEntity!.selectedAckSlipImage!]
                    : [],
                isImageMandatory: true,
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
