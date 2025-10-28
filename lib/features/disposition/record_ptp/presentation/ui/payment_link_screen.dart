import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:storage/storage_manager.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../../common/components/contact_numbers_widget.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/offline_widget.dart";
import "components/mode_of_contact_widget.dart";
import "package:localization/localization.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/payment_link_state.dart";
import "../bloc/record_ptp_bloc.dart";

class PaymentLinkScreen extends StatefulWidget {
  PaymentLinkScreen({super.key});

  @override
  State<PaymentLinkScreen> createState() => _PaymentLinkScreenState();
}

class _PaymentLinkScreenState extends State<PaymentLinkScreen> {
  late TextEditingController overdueAmountController;
  late TextEditingController mobileNumberController;
  late TextEditingController installmentAmountController;
  late TextEditingController afcController;
  late TextEditingController craController;
  late TextEditingController amountCalculatedController;

  double amountCalculated = 0;

  void updateAmountCalculated() {
    double installmentAmount =
        double.tryParse(installmentAmountController.text) ?? 0;
    double afc = double.tryParse(afcController.text) ?? 0;
    double cra = double.tryParse(craController.text) ?? 0;
    amountCalculated = installmentAmount + afc + cra;

    amountCalculatedController.text = amountCalculated.toString();
  }

  @override
  void initState() {
    super.initState();
    overdueAmountController = TextEditingController();
    mobileNumberController = TextEditingController();
    installmentAmountController = TextEditingController(text: "0");
    afcController = TextEditingController(text: "0");
    craController = TextEditingController(text: "0");
    amountCalculatedController =
        TextEditingController(text: amountCalculated.toString());
    installmentAmountController.addListener(updateAmountCalculated);
    afcController.addListener(updateAmountCalculated);
    craController.addListener(updateAmountCalculated);
  }

  @override
  void dispose() {
    super.dispose();
    overdueAmountController.dispose();
    mobileNumberController.dispose();
    installmentAmountController.dispose();
    afcController.dispose();
    craController.dispose();
    amountCalculatedController.dispose();
  }

  String getAfcHelperText(PaymentLinkDataState state) {
    final double afcValue =
        state.recordPtpEntity?.allocatedAccountEntity?.aic ?? 0;
    if (afcValue == 0 && (double.tryParse(afcController.text) ?? 0) > 0) {
      return "No charges due";
    } else if (afcController.text.isNotEmpty &&
        (double.tryParse(afcController.text) ?? 0) > afcValue) {
      return "Amount cannot exceed ₹$afcValue";
    } else {
      return "";
    }
  }

  bool getAfcIsError(PaymentLinkDataState state) {
    final double afcValue =
        state.recordPtpEntity?.allocatedAccountEntity?.aic ?? 0;
    if (afcController.text.isNotEmpty &&
        (double.tryParse(afcController.text) ?? 0) > afcValue) {
      return true;
    }
    return false;
  }

  String getCraHelperText(PaymentLinkDataState state) {
    final double craValue =
        state.recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0;
    if (craValue == 0 && (double.tryParse(craController.text) ?? 0) > 0) {
      return "No charges due";
    } else if (craController.text.isNotEmpty &&
        (double.tryParse(craController.text) ?? 0) > craValue) {
      return "Amount cannot exceed ₹$craValue";
    } else {
      return "";
    }
  }

  bool getCraIsError(PaymentLinkDataState state) {
    final double craValue =
        state.recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0;
    if (craController.text.isNotEmpty &&
        (double.tryParse(craController.text) ?? 0) > craValue) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.dispositionAndDepositionLocalization.paymentLinkText,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ValueKey("k_back_button"),
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context, false);
          },
        ),
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [context.collectionCommonLocalization.raiseATicketText],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      collectionGlobalNavigatorKey.currentState?.push(
                        MaterialPageRoute(
                          settings: RouteSettings(
                              name: AppRouteNames.raiseATicketScreen),
                          builder: (context) => RaiseATicketScreen(),
                        ),
                      );
                    }
                }
              }),
        ],
      ),
      body: Column(
        children: [
          FutureBuilder<bool>(
            future: CommonUtils.getNetworkStatus(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting ||
                  snapshot.hasError) {
                return const SizedBox();
              } else {
                return snapshot.requireData
                    ? const SizedBox()
                    : OfflineWidget(
                        subTitle: context.collectionCommonLocalization
                            .dataWillBeUploadedWhenYouAreOnlineText,
                        localStorage: Storage.localManager);
              }
            },
          ),
          Expanded(
            child: BlocConsumer<PaymentLinkBloc, PaymentLinkDataState>(
              listener: (context, state) {
                if (state.recordPtpMomAlert != null) {
                  _recordDialogPopup(state.recordPtpMomAlert!, context);
                }
                if (state.restriction != null &&
                    state.restriction!.isNotEmpty) {
                  List<RestrictionType> restriction = state.restriction!;
                  UserRestrictionsDialogHelper.showPopUp(
                      buildContext: context,
                      restrictionType: restriction.first);
                }
              },
              builder: (context, state) {
                overdueAmountController.text =
                    CommonUtils.computeTotalOverDueAmount(state.recordPtpEntity)
                        .toString();
                mobileNumberController.text = CommonUtils.getMaskedNumber(
                    CommonUtils.getPrimaryContactNumber(state.recordPtpEntity
                            ?.allocatedAccountEntity?.contactNumberList ??
                        []));
                return Container(
                  color: AppColors.primaryBackgroundWhite,
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Container(
                                margin: EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                  top: Constants.kPadding16,
                                  bottom: Constants.kPadding40,
                                ),
                                padding: EdgeInsets.symmetric(
                                    vertical: Constants.kPadding12),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryWhite,
                                  borderRadius: BorderRadius.circular(
                                      Constants.kBorderRadius10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      blurRadius: Constants.kBorderRadius10,
                                    ),
                                  ],
                                ),
                                child: Wrap(
                                  children: [
                                    SearchWidgetComponent(
                                      key: ValueKey(kpaymentHpa),
                                      hpaNumber: state
                                              .recordPtpEntity
                                              ?.allocatedAccountEntity
                                              ?.loanAccountNumber ??
                                          "",
                                      isDisableSearch: true,
                                      label: context
                                          .collectionCommonLocalization.hpaText,
                                      isOutLinedSearchBox: true,
                                    ),
                                    GestureDetector(
                                      child: OutlinedTextFieldWidgetV2(
                                        labelText: context
                                            .dispositionAndDepositionLocalization
                                            .totalOverdueAmountText,
                                        hintText: "",
                                        textEditingController:
                                            overdueAmountController,
                                        inputText: CommonUtils
                                                .computeTotalOverDueAmount(
                                                    state.recordPtpEntity)
                                            .toString(),
                                        readOnly: true,
                                        editEnabled: false,
                                        trailingIcon: Icon(
                                          FOSIcons.info_blue,
                                          color: AppColors.secondaryBlue,
                                        ),
                                      ),
                                      onTap: () {
                                        context.read<PaymentLinkBloc>().add(
                                            PaymentLinkOverDueInfoTappedEvent());
                                      },
                                    ),
                                    if ((state.showInfoView ?? false) &&
                                        (CommonUtils.computeTotalOverDueAmount(
                                                state.recordPtpEntity) >
                                            0)) ...[
                                      OverDueDetailWidget(
                                          recordPtpEntity:
                                              state.recordPtpEntity),
                                    ],
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: Constants.kPadding20),
                                      child: ModeOfContactWidget(
                                        isEnabled: false,
                                        key: ValueKey(state.recordPtpEntity
                                            ?.selectModeOfContact),
                                        title: context
                                            .dispositionAndDepositionLocalization
                                            .modeOfContactText,
                                        isMandatory: true,
                                        titleTextStyle:
                                            AppFonts.georamaRegular14,
                                        radioOptions: state
                                            .recordPtpEntity?.modeOfContact,
                                        selectedOption: state.recordPtpEntity
                                            ?.selectModeOfContact,
                                        onSelected: (selectedValue) {},
                                      ),
                                    ),
                                    DropdownWidget(
                                      dropdownItems: [
                                        state
                                                .recordPtpEntity
                                                ?.selectSubDispositionEntity
                                                ?.name ??
                                            ""
                                      ],
                                      selectedItem: state
                                              .recordPtpEntity
                                              ?.selectSubDispositionEntity
                                              ?.name ??
                                          "",
                                      labelText: kPaymentMode,
                                      jsonKey: "FC_PaymentMode",
                                      isEditable: false,
                                      isMandatory: true,
                                      onDropDownSelection: (value) {},
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: kMobileNumber,
                                      hintText: "",
                                      textEditingController:
                                          mobileNumberController,
                                      inputText: CommonUtils.getMaskedNumber(
                                        CommonUtils.getPrimaryContactNumber(
                                            state
                                                    .recordPtpEntity
                                                    ?.allocatedAccountEntity
                                                    ?.contactNumberList ??
                                                []),
                                      ),
                                      readOnly: true,
                                      editEnabled: false,
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: context
                                          .dispositionAndDepositionLocalization
                                          .installmentAmountText,
                                      hintText: "",
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      keyBoardType: TextInputType.number,
                                      isMandatory: true,
                                      textEditingController:
                                          installmentAmountController,
                                      prefixText: kRupees,
                                      onChanged: (value) {
                                        updateAmountCalculated();
                                        final parsedValue =
                                            double.tryParse(value) ?? 0.0;
                                        context.read<PaymentLinkBloc>().add(
                                              PaymentLinkFieldChangeEvent(
                                                  installmentAmount:
                                                      parsedValue),
                                            );
                                      },
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: context
                                          .dispositionAndDepositionLocalization
                                          .afcText,
                                      hintText: "",
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      keyBoardType: TextInputType.number,
                                      isMandatory: true,
                                      textEditingController: afcController,
                                      isError: getAfcIsError(state),
                                      helperText: getAfcHelperText(state),
                                      prefixText: kRupees,
                                      onChanged: (value) {
                                        updateAmountCalculated();
                                        final parsedValue =
                                            double.tryParse(value) ?? 0.0;
                                        context.read<PaymentLinkBloc>().add(
                                              PaymentLinkFieldChangeEvent(
                                                  afcAmount: parsedValue),
                                            );
                                      },
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: context
                                          .dispositionAndDepositionLocalization
                                          .craText,
                                      hintText: "",
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      keyBoardType: TextInputType.number,
                                      isMandatory: true,
                                      textEditingController: craController,
                                      isError: getCraIsError(state),
                                      helperText: getCraHelperText(state),
                                      prefixText: kRupees,
                                      onChanged: (value) {
                                        updateAmountCalculated();
                                        final parsedValue =
                                            double.tryParse(value) ?? 0.0;
                                        context.read<PaymentLinkBloc>().add(
                                              PaymentLinkFieldChangeEvent(
                                                  craAmount: parsedValue),
                                            );
                                      },
                                    ),
                                    OutlinedTextFieldWidgetV2(
                                      labelText: context
                                          .dispositionAndDepositionLocalization
                                          .amountToBeCalculatedText,
                                      hintText: "",
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      isMandatory: true,
                                      readOnly: true,
                                      textEditingController:
                                          amountCalculatedController,
                                      prefixText: kRupees,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: Constants.kPadding20,
                                right: Constants.kPadding20,
                                bottom: Constants.kPadding20),
                            child: BlocBuilder<PaymentLinkBloc,
                                PaymentLinkDataState>(
                              builder: (context, state) {
                                bool? isShowSubmit = state.isSubmitEnable;
                                return FilledButtonWidget(
                                  onButtonPress: isShowSubmit == true
                                      ? () {
                                          context
                                              .read<PaymentLinkBloc>()
                                              .add(PaymentLinkSubmitEvent());
                                        }
                                      : null,
                                  title: context
                                      .collectionCommonLocalization.submitText,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      if (state.showLoader == true) ...[
                        Container(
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
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _recordDialogPopup(RecordPtpAlert alert, BuildContext buildContext) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnSubmit"),
          image: alert.image,
          title: alert.title,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: alert.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.popUntil((route) =>
                route.settings.name == AppRouteNames.accountDetails ||
                route.isFirst);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.popUntil((route) {
              return route.settings.name == AppRouteNames.accountDetails ||
                  route.isFirst;
            });
          },
        );
      },
      barrierDismissible: false,
    );
  }
}

class OverDueDetailWidget extends StatelessWidget {
  final RecordPtpEntity? recordPtpEntity;

  OverDueDetailWidget({super.key, required this.recordPtpEntity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: Constants.kPadding20,
        right: Constants.kPadding20,
        top: Constants.kPadding32,
        bottom: Constants.kPadding16,
      ),
      decoration: BoxDecoration(
        color: context.getColor(AppColor.primary_white),
        borderRadius: BorderRadius.circular(Constants.kBorderRadius10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: Constants.kBorderRadius10,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(
            left: Constants.kPadding16,
            right: Constants.kPadding40,
            top: Constants.kPadding16,
            bottom: Constants.kPadding16),
        child: Wrap(
          runSpacing: Constants.kSize8,
          children: [
            Visibility(
              visible:
                  (recordPtpEntity?.allocatedAccountEntity?.currentDemand ??
                          0) !=
                      0,
              child: OverDueDetailKeyValueWidget(
                  keyString: context
                      .dispositionAndDepositionLocalization.currentDemandText,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.currentDemand ?? 0).toString()}"),
            ),
            Visibility(
              visible: (CommonUtils.convertAmount(
                      recordPtpEntity?.allocatedAccountEntity?.amount ??
                          "0")) !=
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: context
                      .dispositionAndDepositionLocalization.overdueDemandText,
                  valueString:
                      " $kRupees ${CommonUtils.convertAmount(recordPtpEntity?.allocatedAccountEntity?.amount ?? "0")}"),
            ),
            Visibility(
              visible: (recordPtpEntity?.allocatedAccountEntity?.aic ?? 0) > 0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kPenalCharges,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.aic ?? 0).toString()}"),
            ),
            Visibility(
              visible:
                  (recordPtpEntity?.allocatedAccountEntity?.legalCharges ?? 0) >
                      0,
              child: OverDueDetailKeyValueWidget(
                  keyString: context
                      .dispositionAndDepositionLocalization.legalChargesText,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.legalCharges ?? 0).toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.chequeReturnCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: context.dispositionAndDepositionLocalization
                      .chequeReturnChargesText,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0).toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.vehicleReleaseCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kRepossessionCharges,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.vehicleReleaseCharges ?? 0).toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.cashHandlingCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: context.dispositionAndDepositionLocalization
                      .cashHandlingChargesText,
                  valueString:
                      " $kRupees ${(recordPtpEntity?.allocatedAccountEntity?.cashHandlingCharges ?? 0).toString()}"),
            ),
          ],
        ),
      ),
    );
  }
}

class OverDueDetailKeyValueWidget extends StatelessWidget {
  const OverDueDetailKeyValueWidget(
      {super.key, this.keyString, this.valueString});

  final String? keyString;
  final String? valueString;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            keyString ?? "",
            style: AppFonts.georamaRegular12,
          ),
        ),
        Text(
          valueString ?? "",
          style:
              AppFonts.georamaRegular12.copyWith(fontWeight: FontWeight.w700),
        )
      ],
    );
  }
}
