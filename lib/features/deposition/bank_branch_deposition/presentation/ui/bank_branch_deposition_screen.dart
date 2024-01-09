import "dart:developer";

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:image_picker/image_picker.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../disposition/record_ptp/presentation/ui/components/image_capture_component.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "../../../view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "../../domain/entities/bank_branch_deposition_entity.dart";
import "../bloc/bank_branch_deposition_bloc.dart";
import "components/bank_branch_deposition_key_value_widget.dart";
import "components/place_of_deposit_widget.dart";
import "components/searchable_drop_down_widget.dart";

class BankBranchDepositionScreen extends StatelessWidget {
  BankBranchDepositionScreen({
    super.key,
    required this.bankBranchDepositionEntity,
  });

  final BankBranchDepositionEntity bankBranchDepositionEntity;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BankBranchDepositionBloc(),
      child: BankBranchDepositionView(
        bankBranchDepositionEntity: bankBranchDepositionEntity,
      ),
    );
  }
}

class BankBranchDepositionView extends StatefulWidget {
  final BankBranchDepositionEntity bankBranchDepositionEntity;

  const BankBranchDepositionView(
      {super.key, required this.bankBranchDepositionEntity});

  @override
  State<BankBranchDepositionView> createState() =>
      _BankBranchDepositionViewState();
}

class _BankBranchDepositionViewState extends State<BankBranchDepositionView> {
  TextEditingController mmfslBranchTextEditingController =
      TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    context.read<BankBranchDepositionBloc>().add(GetInitialDetailsEvent(
        bankBranchDepositionEntity: widget.bankBranchDepositionEntity));
    context.read<BankBranchDepositionBloc>().add(GetLocationDetailsEvent());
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
        key: const ValueKey("bank_branch_deposition_screen_scaffold"),
        backgroundColor: context.getColor(AppColor.primary_background_white),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            kBankBranchDepositionTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  kHelpdesk,
                ],
                onItemSelected: (value) {
                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(builder: (context) {
                    return RaiseATicketScreen();
                  }));
                })
          ],
          leadingIcon: IconButton(
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "backButton",
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: BlocConsumer<BankBranchDepositionBloc, BankBranchDepositionState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state.depositionState ==
                BankBranchDepositionStateStatus.failure) {
              context.showSnackBarView(state.errorMessage ?? kFailedText);
            } else if (state.depositionState ==
                BankBranchDepositionStateStatus.submitDepositionSuccess) {
              showDialog(
                context: collectionGlobalNavigatorKey.currentContext!,
                builder: (context) {
                  return CustomDialogBoxWidget(
                    image: AppAsset.document_success,
                    primaryButtonTitle: kOk,
                    isCloseButtonVisible: true,
                    onCloseButtonClick: () {
                      Navigator.pop(context);
                      collectionGlobalNavigatorKey.currentState
                          ?.pushAndRemoveUntil(
                        MaterialPageRoute(
                          settings: RouteSettings(
                            name: AppRouteNames.viewPayInSlip,
                          ),
                          builder: (context) {
                            return BlocProvider(
                              create: (context) => ViewPayInSlipBloc()
                                ..add(GetViewPaySlipEvent()),
                              child: ViewPayInSlipScreen(),
                            );
                          },
                        ),
                        (route) => route.isFirst,
                      );
                    },
                    onPrimaryButtonClick: () {
                      Navigator.pop(context);
                      collectionGlobalNavigatorKey.currentState
                          ?.pushAndRemoveUntil(
                        MaterialPageRoute(
                          settings: RouteSettings(
                            name: AppRouteNames.viewPayInSlip,
                          ),
                          builder: (context) {
                            return BlocProvider(
                              create: (context) => ViewPayInSlipBloc()
                                ..add(GetViewPaySlipEvent()),
                              child: ViewPayInSlipScreen(),
                            );
                          },
                        ),
                        (route) => route.isFirst,
                      );
                    },
                    title: _getSuccessMessage(state),
                  );
                },
                barrierDismissible: true,
              );
            } else if (state.depositionState ==
                BankBranchDepositionStateStatus.checkRestriction) {
              List<RestrictionType> restriction = state.restriction!;
              RestrictionType restrictionType = restriction.first;
              switch (restrictionType) {
                case RestrictionType.autoTimeZone:
                  UserRestrictionsDialogHelper.showPopUp(buildContext:
                      context,text:kAutoTimeZoneError,navigationType:RestrictionType.autoTimeZone);
                  break;
                case RestrictionType.gps:
                  UserRestrictionsDialogHelper.showPopUp(buildContext:
                  context,text:kGpsError,navigationType:RestrictionType.gps);
                  break;
                default:
                  break;
              }
            } else if (state.depositionState ==
                BankBranchDepositionStateStatus.submit) {
              BlocProvider.of<BankBranchDepositionBloc>(context)
                  .add(SubmitBankBranchDepositionEvent());
            }
          },
          builder: (context, state) {
            List<XFile> selectedAcknowledgementSlipImages = [];
            if (state.bankBranchDepositionEntity
                    ?.selectedAcknowledgmentSlipImage !=
                null) {
              selectedAcknowledgementSlipImages.add(state
                  .bankBranchDepositionEntity!
                  .selectedAcknowledgmentSlipImage!);
            }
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
                                  "$kPayInSlipNumber",
                                  "${state.bankBranchDepositionEntity?.payInSlipNo}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "$kPayInSlipAmount",
                                  "₹${state.bankBranchDepositionEntity?.payInSlipAmount}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "$kTotalNumberOfReceipts",
                                  "${state.bankBranchDepositionEntity?.totalNoOfReceipts}",
                                  bottomPadding: Constants.kPadding10,
                                ),
                                BankBranchDepositionKeyValueWidget(
                                  "$kMode",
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
                                  title: kPlaceOfDeposit,
                                  radioOptions: state.bankBranchDepositionEntity
                                      ?.getPlaceOfDepositList(),
                                  selectedOption: state
                                      .bankBranchDepositionEntity
                                      ?.getSelectedPlaceOfDeposit(),
                                  isEnabled: state.bankBranchDepositionEntity
                                      ?.isEnablePlaceOfDeposit(),
                                  onSelected: (selectedValue) {
                                    final placeOfDepositType =
                                        selectedValue == kBank
                                            ? PlaceOfDepositType.bank
                                            : PlaceOfDepositType.mmfslBranch;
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
                                            ?.selectedBankDetail
                                            ?.branchName ??
                                        "",
                                    labelText: kBankAccount,
                                    jsonKey: "FC_BankAccount",
                                    isEditable: true,
                                    isRemoveFloatingOverlay: true,
                                    onDropDownSelection:
                                        (String? selectionValue) {
                                      BlocProvider.of<BankBranchDepositionBloc>(
                                              context)
                                          .add(SelectBankAccountEvent(
                                              selectionValue));
                                    },
                                    isMandatory: true,
                                  ),
                                  const SizedBox(height: Constants.kSize12),
                                  Padding(
                                    padding:
                                        const EdgeInsets.all(Constants.kSize20),
                                    child: ImageCaptureWidget(
                                      title: kAcknowledgementSlip,
                                      subTitle: "",
                                      isMultipleImageRequired: false,
                                      toolTiptext: kAcknowledgementSlipTooltip,
                                      imageList:
                                          selectedAcknowledgementSlipImages,
                                      isImageMandatory: true,
                                      onCaptureSuccess: (imageList) {
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(SelectAcknowledgmentSlipEvent(
                                          selectedAcknowledgmentSlipImage:
                                              imageList.first,
                                        ));
                                      },
                                      onImageDeleted: (imageList) {
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(
                                                SelectAcknowledgmentSlipEvent());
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
                                          color: context.getColor(
                                              AppColor.secondary_blue),
                                          FOSIcons.info_blue,
                                          size: Constants.kPadding26,
                                        ),
                                        const SizedBox(width: Constants.kSize4),
                                        Expanded(
                                          child: Text(
                                            kEnsureAmountAndSlipIsCorrectInfo,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: Constants.kSize20),
                                ] else if (state.bankBranchDepositionEntity
                                        ?.placeOfDepositType ==
                                    PlaceOfDepositType.mmfslBranch)
                                  Padding(
                                    padding:
                                        const EdgeInsets.all(Constants.kSize20),
                                    child: TextFieldSearch(
                                      label: kBranch,
                                      hintText: kSelectBranch,
                                      onChange: (val) {
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(SearchBankBranchAndCode(val));
                                      },
                                      initialList: state
                                              .bankBranchDepositionEntity
                                              ?.listBankBranchAndCode ??
                                          [],
                                      controller:
                                          mmfslBranchTextEditingController,
                                      onSelect: (index) {
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(SelectBankBranchAndCodeEvent(
                                                index));
                                      },
                                      onClear: () {
                                        mmfslBranchTextEditingController
                                            .clear();
                                        BlocProvider.of<
                                                    BankBranchDepositionBloc>(
                                                context)
                                            .add(ClearBankBranchAndCodeEvent());
                                      },
                                    ),
                                  )
                                else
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
                                  context.read<BankBranchDepositionBloc>().add(
                                      CheckAllDeniedRestrictionBankDepositionEvent());
                                }
                              : null,
                          title: kSubmit,
                        )),
                  ],
                ),
                if (state.depositionState ==
                    BankBranchDepositionStateStatus.loading)
                  Container(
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
      return kSubmitBankDeposition;
    } else {
      return kSubmitBankDepositionWithAllAutofinContracts;
    }
  }
}
