import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../../core/components/no_data_found_widget.dart";
import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../bloc/update_bank_unclear_ack_bloc.dart";

class UpdateBankUnclearAckWidget extends StatelessWidget {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  final Function(String)? onSuccessSubmitPIS;
  UpdateBankUnclearAckWidget(
      {super.key,
      required this.bankBranchDepositionEntity,
      this.onSuccessSubmitPIS});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateBankUnclearAckBloc()
        ..add(GetInitialDetailsEvent(
            bankBranchDepositionEntity: bankBranchDepositionEntity)),
      child: BlocConsumer<UpdateBankUnclearAckBloc, UpdateBankUnclearAckState>(
        listener: (context, state) {
          if (state.depositionState ==
              UpdateBankUnclearAckStateStatus.failure) {
            context.showSnackBarView(
              state.errorMessage ??
                  context.collectionCommonLocalization.failureText,
              key: ValueKey("snackbarview_bank_branch_deposition"),
            );
          } else if (state.depositionState ==
              UpdateBankUnclearAckStateStatus.submitDepositionSuccess) {
            onSuccessSubmitPIS?.call(_getSuccessMessage(context, state));
          }
        },
        builder: (context, state) {
          List<XFile> selectedAcknowledgementSlipImages = [];
          if ((state.bankBranchDepositionEntity?.listBankBranchAckPisEntity
                      .isNotEmpty ??
                  false) &&
              state.bankBranchDepositionEntity?.listBankBranchAckPisEntity.first
                      .selectedAckSlipImage !=
                  null) {
            selectedAcknowledgementSlipImages.add(state
                .bankBranchDepositionEntity!
                .listBankBranchAckPisEntity
                .first
                .selectedAckSlipImage!);
          }
          return Stack(
            children: [
              state.bankBranchDepositionEntity?.listBankBranchAckPisEntity
                          .isNotEmpty ??
                      false
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: Constants.kSize20,
                            bottom: Constants.kSize20,
                            left: Constants.kSize20,
                          ),
                          child: Row(
                            children: [
                              Text(
                                context.dispositionAndDepositionLocalization
                                    .updateBankDetails,
                                style: Theme.of(context).textTheme.displayLarge,
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  FOSIcons.close,
                                  color: context
                                      .getColor(AppColor.primary_dark_grey),
                                  semanticLabel: "closeButton",
                                ),
                              ),
                            ],
                          ),
                        ),
                        DropdownWidget(
                          dropdownItems: state
                                  .bankBranchDepositionEntity?.listBankDetails
                                  ?.map((e) => e.branchName ?? "")
                                  .toList() ??
                              [],
                          selectedItem: state
                                  .bankBranchDepositionEntity
                                  ?.listBankBranchAckPisEntity
                                  .first
                                  .selectedMappedBankDetailEntity
                                  ?.branchName ??
                              "",
                          labelText: context
                              .dispositionAndDepositionLocalization
                              .bankAccountText,
                          jsonKey: "FC_BankAccount",
                          isEditable: true,
                          isRemoveFloatingOverlay: true,
                          onDropDownSelection: (String? selectionValue) {
                            BlocProvider.of<UpdateBankUnclearAckBloc>(context)
                                .add(
                              SelectBankAccountEvent(bankBranchDepositionEntity
                                  .listBankDetails
                                  ?.firstWhere(
                                      (e) => e.branchName == selectionValue)),
                            );
                          },
                          isMandatory: true,
                        ),
                        const SizedBox(height: Constants.kSize12),
                        Padding(
                          padding: const EdgeInsets.all(Constants.kSize20),
                          child: ImageCaptureWidget(
                            key: BankBranchDepositionWidgetKeys.ackSlip,
                            title: context.dispositionAndDepositionLocalization
                                .acknowledgementSlipText,
                            subTitle: "",
                            isMultipleImageRequired: false,
                            toolTiptext: context
                                .dispositionAndDepositionLocalization
                                .acknowledgmentImageTooltipText,
                            imageList: selectedAcknowledgementSlipImages,
                            isImageMandatory: true,
                            onCaptureSuccess: (imageList) {
                              BlocProvider.of<UpdateBankUnclearAckBloc>(context)
                                  .add(SelectAcknowledgmentSlipEvent(
                                selectedAcknowledgmentSlipImage:
                                    imageList.first,
                              ));
                            },
                            onImageDeleted: (imageList) {
                              BlocProvider.of<UpdateBankUnclearAckBloc>(context)
                                  .add(SelectAcknowledgmentSlipEvent());
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Constants.kSize20,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                color:
                                    context.getColor(AppColor.secondary_blue),
                                FOSIcons.info_blue,
                                size: Constants.kPadding26,
                              ),
                              const SizedBox(width: Constants.kSize4),
                              Expanded(
                                child: Text(
                                  context.dispositionAndDepositionLocalization
                                      .ensurePISAmountCorrectText,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: Constants.kSize20),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: Constants.kPadding20,
                              right: Constants.kPadding20,
                              bottom: Constants.kPadding20),
                          child: FilledButtonWidget(
                            onButtonPress: state.isSubmitEnable ?? false
                                ? () {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                    context
                                        .read<UpdateBankUnclearAckBloc>()
                                        .add(SubmitBankBranchDepositionEvent());
                                  }
                                : null,
                            title:
                                context.collectionCommonLocalization.submitText,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        NoDataFoundWidget(),
                      ],
                    ),
              if (state.depositionState ==
                  UpdateBankUnclearAckStateStatus.loading)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.only(bottom: kToolbarHeight),
                    key: ValueKey("k_showLoader_ImageViewWidget"),
                    color: Colors.transparent,
                    child: Center(
                      child: ImageViewWidget(
                        asset: AppAsset.circular_loader,
                        height: Constants.kSize60,
                        width: Constants.kSize60,
                      ),
                    ),
                  ),
                )
            ],
          );
        },
      ),
    );
  }

  String _getSuccessMessage(
      BuildContext context, UpdateBankUnclearAckState state) {
    if ((state.bankBranchDepositionEntity?.receiptDetails
                ?.where((e) =>
                    e.accountType?.toLowerCase() == kFinnone.toLowerCase())
                .toList()
                .length ??
            0) >
        0) {
      return context.dispositionAndDepositionLocalization
          .detailsUpdatedSuccessfullyForCashierAckText;
    } else {
      return context.dispositionAndDepositionLocalization
          .pleaseVisitBranchForSubmissionText;
    }
  }
}
