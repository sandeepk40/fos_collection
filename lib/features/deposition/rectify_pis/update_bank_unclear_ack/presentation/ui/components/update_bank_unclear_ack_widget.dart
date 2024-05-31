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

import "../../../../../../../core/components/no_data_found_widget.dart";
import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../core/extensions/context_extensions.dart";
import "../../../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../../../bank_branch_deposition/presentation/ui/components/add_bank_branch_ack_pis_widget.dart";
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
          return Stack(
            children: [
              Column(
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
                            color: context.getColor(AppColor.primary_dark_grey),
                            semanticLabel: "closeButton",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: state.bankBranchDepositionEntity?.listAckPisEntity
                                  .isNotEmpty ??
                              false
                          ? SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  DropdownWidget(
                                    dropdownItems: state
                                            .bankBranchDepositionEntity
                                            ?.listBankDetails
                                            ?.map((e) => e.branchName ?? "")
                                            .toList() ??
                                        [],
                                    selectedItem: state
                                            .bankBranchDepositionEntity
                                            ?.selectedBankDetailEntity
                                            ?.branchName ??
                                        "",
                                    labelText: context
                                        .dispositionAndDepositionLocalization
                                        .bankAccountText,
                                    jsonKey: "FC_BankAccount",
                                    isEditable: false,
                                    isRemoveFloatingOverlay: true,
                                    onDropDownSelection:
                                        (String? selectionValue) {},
                                    isMandatory: true,
                                  ),
                                  const SizedBox(height: Constants.kSize12),
                                  ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: bankBranchDepositionEntity
                                          .listAckPisEntity.length,
                                      itemBuilder: (_, index) {
                                        return AddAckPisWidget(
                                          index: index,
                                          onAckPisDelete: () {
                                            context
                                                .read<
                                                    UpdateBankUnclearAckBloc>()
                                                .add(
                                                    SelectAcknowledgmentSlipEvent(
                                                        index));
                                          },
                                          ackPisEntity:
                                              bankBranchDepositionEntity
                                                  .listAckPisEntity[index],
                                          onAckPisSelection: (xFile) {
                                            context
                                                .read<
                                                    UpdateBankUnclearAckBloc>()
                                                .add(
                                                    SelectAcknowledgmentSlipEvent(
                                                  index,
                                                  selectedAcknowledgmentSlipImage:
                                                      xFile,
                                                ));
                                          },
                                          deleteServerImageAction: (index) {
                                            context
                                                .read<
                                                    UpdateBankUnclearAckBloc>()
                                                .add(DeleteServerImageEvent(
                                                    index));
                                          },
                                          deleteCardButtonRequired: false,
                                        );
                                      }),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: Constants.kSize20,
                                      vertical: Constants.kSize20,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          color: context.getColor(
                                              AppColor.secondary_blue),
                                          FOSIcons.info_blue,
                                          size: Constants.kPadding26,
                                        ),
                                        const SizedBox(width: Constants.kSize4),
                                        Expanded(
                                          child: Text(
                                            context
                                                .dispositionAndDepositionLocalization
                                                .ensurePISAmountCorrectText,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                NoDataFoundWidget(),
                              ],
                            )),
                  state.bankBranchDepositionEntity?.listAckPisEntity
                              .isNotEmpty ??
                          false
                      ? Padding(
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
                        )
                      : IgnorePointer(),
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
