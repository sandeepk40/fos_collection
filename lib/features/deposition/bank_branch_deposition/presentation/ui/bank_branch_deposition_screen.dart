import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/constants/deposition_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../domain/entities/bank_branch_deposition_entity.dart";
import "../bloc/bank_branch_deposition_bloc.dart";
import "bank_branch_deposition_actions.dart";
import "components/add_bank_branch_ack_pis_widget.dart";
import "components/bank_branch_deposition_key_value_widget.dart";
import "components/place_of_deposit_widget.dart";

class BankBranchDepositionScreen extends StatelessWidget {
  BankBranchDepositionScreen({
    super.key,
    required this.bankBranchDepositionEntity,
    this.bankBranchDepositionActions,
  });

  final BankBranchDepositionEntity bankBranchDepositionEntity;
  final BankBranchDepositionActions? bankBranchDepositionActions;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BankBranchDepositionBloc(),
      child: BankBranchDepositionView(
        bankBranchDepositionEntity: bankBranchDepositionEntity,
        bankBranchDepositionActions:
            bankBranchDepositionActions ?? BankBranchDepositionActions(),
      ),
    );
  }
}

class BankBranchDepositionView extends StatefulWidget {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  final BankBranchDepositionActions? bankBranchDepositionActions;

  const BankBranchDepositionView({
    super.key,
    required this.bankBranchDepositionEntity,
    this.bankBranchDepositionActions,
  });

  @override
  State<BankBranchDepositionView> createState() =>
      _BankBranchDepositionViewState();
}

class _BankBranchDepositionViewState extends State<BankBranchDepositionView> {
  late TextEditingController mmfslBranchTextEditingController;

  @override
  void initState() {
    super.initState();
    mmfslBranchTextEditingController = TextEditingController();
    context.read<BankBranchDepositionBloc>().add(GetInitialDetailsEvent(
        bankBranchDepositionEntity: widget.bankBranchDepositionEntity));
    context.read<BankBranchDepositionBloc>().add(GetLocationDetailsEvent());
    if (widget.bankBranchDepositionEntity.placeOfDepositType != null) {
      if (!(widget.bankBranchDepositionEntity.isRectify ?? false)) {
        context.read<BankBranchDepositionBloc>().add(SelectPlaceOfDepositEvent(
            widget.bankBranchDepositionEntity.placeOfDepositType!));
      }
    } else if (!widget.bankBranchDepositionEntity.isEnablePlaceOfDeposit()) {
      context
          .read<BankBranchDepositionBloc>()
          .add(SelectPlaceOfDepositEvent(PlaceOfDepositType.mmfslBranch));
    }
  }

  @override
  void dispose() {
    mmfslBranchTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        key: BankBranchDepositionWidgetKeys.bankBranchScaffold,
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.dispositionAndDepositionLocalization
                .bankBranchDepositionTitleText,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.helpdeskText,
                ],
                onItemSelected: (value) {
                  widget.bankBranchDepositionActions?.onHelpDeskKebabMenuTap();
                })
          ],
          leadingIcon: IconButton(
            key: BankBranchDepositionWidgetKeys.backButton,
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "backButton",
            ),
            onPressed: () {
              widget.bankBranchDepositionActions?.onBackButtonTap();
            },
          ),
        ),
        body: BlocConsumer<BankBranchDepositionBloc, BankBranchDepositionState>(
          listener: (context, state) {
            if (state.depositionState ==
                BankBranchDepositionStateStatus.failure) {
              context.showSnackBarView(
                state.errorMessage ??
                    context.collectionCommonLocalization.failureText,
                key: BankBranchDepositionWidgetKeys.snackBar,
              );
            } else if (state.depositionState ==
                BankBranchDepositionStateStatus.submitDepositionSuccess) {
              showDialog(
                context: collectionGlobalNavigatorKey.currentContext!,
                barrierDismissible: false,
                builder: (context) {
                  return CustomDialogBoxWidget(
                    key: BankBranchDepositionWidgetKeys.dialogKey,
                    image: AppAsset.document_success,
                    primaryButtonTitle:
                        context.dispositionAndDepositionLocalization.okText,
                    isCloseButtonVisible: true,
                    onCloseButtonClick: () {
                      widget.bankBranchDepositionActions
                          ?.onCloseOrOkButtonTapFromCustomDialog(
                              context: context,
                              isFromRectification:
                                  widget.bankBranchDepositionEntity.isRectify);
                    },
                    onPrimaryButtonClick: () {
                      widget.bankBranchDepositionActions
                          ?.onCloseOrOkButtonTapFromCustomDialog(
                              context: context,
                              isFromRectification:
                                  widget.bankBranchDepositionEntity.isRectify);
                    },
                    title: _getSuccessMessage(state),
                  );
                },
              );
            } else if (state.depositionState ==
                    BankBranchDepositionStateStatus.permissionCheck &&
                state.restriction != null &&
                state.restriction!.isNotEmpty) {
              List<RestrictionType> restriction = state.restriction!;
              UserRestrictionsDialogHelper.showPopUp(
                  buildContext: context, restrictionType: restriction.first);
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                            margin: const EdgeInsets.all(Constants.kPadding20),
                            decoration: BoxDecoration(
                              color: AppColors.primaryWhite,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  blurRadius: 10.0,
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: Constants.kSize20),
                                BankBranchDepositionKeyValueWidget(
                                  "${context.dispositionAndDepositionLocalization.payInSlipNumberText}",
                                  "${state.bankBranchDepositionEntity?.payInSlipNo}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "${context.dispositionAndDepositionLocalization.payInSlipAmountText}",
                                  "₹${state.bankBranchDepositionEntity?.payInSlipAmount}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "${context.dispositionAndDepositionLocalization.totalNumberOfReceiptsText}",
                                  "${state.bankBranchDepositionEntity?.totalNoOfReceipts}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "${context.collectionCommonLocalization.modeText}",
                                  "${state.bankBranchDepositionEntity?.paymentMode}",
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(
                                      Constants.kPadding20),
                                  child: Divider(
                                      thickness: 1,
                                      color: AppColors.primaryLightGrey1),
                                ),
                                PlaceOfDepositWidget(
                                  key: UniqueKey(),
                                  title: context
                                      .dispositionAndDepositionLocalization
                                      .placeOfDepositText,
                                  radioOptions: state.bankBranchDepositionEntity
                                      ?.getPlaceOfDepositList(),
                                  selectedOption: state
                                      .bankBranchDepositionEntity
                                      ?.getSelectedPlaceOfDeposit(),
                                  isEnabled: !(state.bankBranchDepositionEntity
                                              ?.isRectify ??
                                          false)
                                      ? state.bankBranchDepositionEntity
                                          ?.isEnablePlaceOfDeposit()
                                      : false,
                                  onSelected: (selectedValue) {
                                    final placeOfDepositType =
                                        selectedValue == kBank
                                            ? PlaceOfDepositType.bank
                                            : PlaceOfDepositType.mmfslBranch;
                                    mmfslBranchTextEditingController.clear();
                                    if (placeOfDepositType ==
                                        PlaceOfDepositType.bank) {
                                      mmfslBranchTextEditingController.clear();
                                    }
                                    BlocProvider.of<BankBranchDepositionBloc>(
                                            context)
                                        .add(SelectPlaceOfDepositEvent(
                                            placeOfDepositType));
                                  },
                                ),
                                if (state.bankBranchDepositionEntity
                                        ?.placeOfDepositType ==
                                    PlaceOfDepositType.bank) ...[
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
                                    isEditable: !(state
                                            .bankBranchDepositionEntity
                                            ?.isRectify ??
                                        false),
                                    isRemoveFloatingOverlay: true,
                                    onDropDownSelection: (String? value) {
                                      final selectedBankDetailEntity = state
                                          .bankBranchDepositionEntity
                                          ?.listBankDetails
                                          ?.firstWhere(
                                              (e) => e.branchName == value);
                                      if (selectedBankDetailEntity != null) {
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(SelectBankAccountEvent(
                                          selectedBankDetailEntity,
                                        ));
                                      }
                                    },
                                    isMandatory: true,
                                  ),
                                  const SizedBox(height: Constants.kSize12),
                                  ListView.builder(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: state
                                                  .bankBranchDepositionEntity
                                                  ?.listAckPisEntity
                                                  .isEmpty ??
                                              false
                                          ? 1
                                          : state.bankBranchDepositionEntity
                                              ?.listAckPisEntity.length,
                                      itemBuilder: (context, index) {
                                        return AddAckPisWidget(
                                          index: index,
                                          isMandatory: index == 0,
                                          ackPisEntity: state
                                                      .bankBranchDepositionEntity
                                                      ?.listAckPisEntity
                                                      .isEmpty ??
                                                  false
                                              ? null
                                              : state.bankBranchDepositionEntity
                                                  ?.listAckPisEntity[index],
                                          onAckPisSelection: (selectedAckPis) {
                                            BlocProvider.of<
                                                        BankBranchDepositionBloc>(
                                                    context)
                                                .add(SelectAcknowledgmentSlipEvent(
                                                    index,
                                                    selectedAcknowledgmentSlipImage:
                                                        selectedAckPis,
                                                    acknowledgementSlipName: (state
                                                                .bankBranchDepositionEntity
                                                                ?.listAckPisEntity[
                                                                    index]
                                                                .acknowledgementSlipName
                                                                ?.isNotEmpty ??
                                                            false)
                                                        ? state
                                                            .bankBranchDepositionEntity
                                                            ?.listAckPisEntity[
                                                                index]
                                                            .acknowledgementSlipName
                                                        : ""));
                                          },
                                          onAckPisDelete: () {
                                            BlocProvider.of<
                                                        BankBranchDepositionBloc>(
                                                    context)
                                                .add(
                                                    SelectAcknowledgmentSlipEvent(
                                                        index));
                                          },
                                          /*deleteCardAction: (value) {
                                            BlocProvider.of<
                                                        BankBranchDepositionBloc>(
                                                    context)
                                                .add(
                                                    DeleteBankBranchAckPisWidgetEvent(
                                                        value));
                                          },*/
                                          deleteServerImageAction: (value) {
                                            BlocProvider.of<
                                                        BankBranchDepositionBloc>(
                                                    context)
                                                .add(DeleteServerImageEvent(
                                                    value));
                                          },
                                        );
                                      }),
                                  if (state.bankBranchDepositionEntity
                                          ?.isRectify ??
                                      false)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        right: Constants.kSize20,
                                        bottom: Constants.kSize20,
                                      ),
                                      child: Row(
                                        children: [
                                          Spacer(),
                                          InkWell(
                                            key: BankBranchDepositionWidgetKeys
                                                .addAckCardWidget,
                                            onTap: () {
                                              if (state.isAddEnable ?? false) {
                                                BlocProvider.of<
                                                            BankBranchDepositionBloc>(
                                                        context)
                                                    .add(
                                                        AddBankBranchAckPisWidgetEvent());
                                              }
                                            },
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(16.0),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    FOSIcons.plus_icon,
                                                    size: Constants.kSize10,
                                                    color: state.isAddEnable ??
                                                            false
                                                        ? context.getColor(
                                                            AppColor
                                                                .secondary_blue)
                                                        : context.getColor(AppColor
                                                            .primary_disabled_grey),
                                                    semanticLabel: "addButton",
                                                  ),
                                                  SizedBox(
                                                    width: Constants.kSize12,
                                                  ),
                                                  Text(
                                                      "${context.dispositionAndDepositionLocalization.addText}",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .titleSmall
                                                          ?.copyWith(
                                                              color: state.isAddEnable ??
                                                                      false
                                                                  ? context.getColor(
                                                                      AppColor
                                                                          .secondary_blue)
                                                                  : context.getColor(
                                                                      AppColor
                                                                          .primary_disabled_grey)))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: Constants.kSize20,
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
                                  const SizedBox(height: Constants.kSize20),
                                ] else
                                  const IgnorePointer(),
                              ],
                            )),
                      ),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            bottom: Constants.kPadding20),
                        child: FilledButtonWidget(
                          onButtonPress: state.isSubmitEnable ?? false
                              ? () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  context
                                      .read<BankBranchDepositionBloc>()
                                      .add(SubmitBankBranchDepositionEvent());
                                }
                              : null,
                          title:
                              context.collectionCommonLocalization.submitText,
                        )),
                  ],
                ),
                if (state.depositionState ==
                    BankBranchDepositionStateStatus.loading)
                  Container(
                    padding: const EdgeInsets.only(bottom: kToolbarHeight),
                    key: BankBranchDepositionWidgetKeys.loaderKey,
                    color: Colors.transparent,
                    child: Center(
                      child: ImageViewWidget(
                        asset: AppAsset.circular_loader,
                        height: Constants.kSize60,
                        width: Constants.kSize60,
                      ),
                    ),
                  )
              ],
            );
          },
        ),
      ),
    );
  }

  String _getSuccessMessage(BankBranchDepositionState state) {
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
