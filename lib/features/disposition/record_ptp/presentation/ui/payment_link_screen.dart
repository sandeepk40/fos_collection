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
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/offline_widget.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "components/mode_of_contact_widget.dart";
import "package:localization/localization.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/payment_link_state.dart";
import "../bloc/record_ptp_bloc.dart";
import "../../../../common/components/contact_number_list_widget.dart";
import "../../../../common/components/fc_text_field_widget.dart";
import "components/mode_of_contact_widget.dart";

class PaymentLinkScreen extends StatelessWidget {
  PaymentLinkScreen({super.key});

  TextEditingController overdueAmountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_record_ptp_mom_scaffold"),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kPaymentLinkNavBarTitle,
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
              popList: [kRaiseATicket],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(builder: (context) {
                        return RaiseATicketScreen();
                      }));
                    }
                }
              }),
        ],
      ),
      body: BlocConsumer<PaymentLinkBloc, PaymentLinkDataState>(
        listener: (context, state) {
          if (state.recordPtpMomAlert != null) {
            _recordDialogPopup(state.recordPtpMomAlert!, context);
          }
          if (state.ptpMomState == RecordPtpStateStatus.checkRestriction) {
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
              case RestrictionType.airplane:
                UserRestrictionsDialogHelper.showPopUp(buildContext:
                context,text:kAirplaneError,navigationType:RestrictionType.airplane);
                break;
              case RestrictionType.network:
                UserRestrictionsDialogHelper.showPopUp(buildContext:
                context,text:kNetworkError,navigationType:RestrictionType.network);
                break;
              default:
                break;
            }
          } else if (state.ptpMomState == RecordPtpStateStatus.submit) {
            context.read<PaymentLinkBloc>().add(PaymentLinkSubmitEvent());
          }
        },
        builder: (context, state) {
          overdueAmountController.text =
              CommonUtils.computeTotalOverDueAmount(state.recordPtpEntity)
                  .toString();
          return Container(
            color: AppColors.primaryBackgroundWhite,
            child: Stack(
              children: [
                Column(
                  children: [
                    FutureBuilder<bool>(
                      future: CommonUtils.getNetworkStatus(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                                ConnectionState.waiting ||
                            snapshot.hasError) {
                          return const SizedBox();
                        } else {
                          return snapshot.requireData
                              ? const SizedBox()
                              : OfflineWidget(
                                  subTitle: kOfflineSubTitle,
                                  localStorage: Storage.localManager);
                        }
                      },
                    ),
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
                                label: kHpa,
                                isOutLinedSearchBox: true,
                              ),
                              GestureDetector(
                                child: OutlinedTextFieldWidgetV2(
                                  labelText: kTotalOverdueAmount,
                                  hintText: "",
                                  textEditingController:
                                      overdueAmountController,
                                  inputText:
                                      CommonUtils.computeTotalOverDueAmount(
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
                                  context
                                      .read<PaymentLinkBloc>()
                                      .add(PaymentLinkOverDueInfoTappedEvent());
                                },
                              ),
                              if ((state.showInfoView ?? false) &&
                                  (state.recordPtpEntity?.allocatedAccountEntity
                                              ?.totalOverdue ??
                                          0) >
                                      0) ...[
                                OverDueDetailWidget(
                                    recordPtpEntity: state.recordPtpEntity),
                              ],
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: Constants.kPadding20),
                                child: ModeOfContactWidget(
                                  isEnabled: false,
                                  key: ValueKey(state
                                      .recordPtpEntity?.selectModeOfContact),
                                  title: kModeOfContact,
                                  isMandatory: true,
                                  titleTextStyle: AppFonts.georamaRegular14,
                                  radioOptions:
                                      state.recordPtpEntity?.modeOfContact,
                                  selectedOption: state
                                      .recordPtpEntity?.selectModeOfContact,
                                  onSelected: (selectedValue) {},
                                ),
                              ),
                              DropdownWidget(
                                dropdownItems: [
                                  state.recordPtpEntity
                                          ?.selectSubDispositionEntity?.name ??
                                      ""
                                ],
                                selectedItem: state.recordPtpEntity
                                        ?.selectSubDispositionEntity?.name ??
                                    "",
                                labelText: kPaymentMode,
                                jsonKey: "FC_PaymentMode",
                                isEditable: false,
                                isMandatory: true,
                                onDropDownSelection: (value) {},
                              ),
                              MobileNumberWidget(state: state),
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
                      child: BlocBuilder<PaymentLinkBloc, PaymentLinkDataState>(
                        builder: (context, state) {
                          bool? isShowSubmit = state.isSubmitEnable;
                          return FilledButtonWidget(
                            onButtonPress: isShowSubmit == true
                                ? () {
                                    context.read<PaymentLinkBloc>().add(
                                        CheckAllDeniedRestrictionPaymentEvent());
                                  }
                                : null,
                            title: kSubmit,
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
  RecordPtpEntity? recordPtpEntity;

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
                          0) >
                      0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kCurrentDemand,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.currentDemand.toString()}"),
            ),
            Visibility(
              visible:
                  (recordPtpEntity?.allocatedAccountEntity?.totalOverdue ?? 0) >
                      0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kOverDueDemand,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.totalOverdue.toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity?.allocatedAccountEntity?.aic ?? 0) > 0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kAIC,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.aic.toString()}"),
            ),
            Visibility(
              visible:
                  (recordPtpEntity?.allocatedAccountEntity?.legalCharges ?? 0) >
                      0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kLegalCharges,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.legalCharges.toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.chequeReturnCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kChequeReturnCharges,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.vehicleReleaseCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kVehicleReleaseCharges,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.vehicleReleaseCharges.toString()}"),
            ),
            Visibility(
              visible: (recordPtpEntity
                          ?.allocatedAccountEntity?.cashHandlingCharges ??
                      0) >
                  0,
              child: OverDueDetailKeyValueWidget(
                  keyString: kCashHandlingCharges,
                  valueString:
                      " $kRupees ${recordPtpEntity?.allocatedAccountEntity?.cashHandlingCharges.toString()}"),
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

class MobileNumberWidget extends StatelessWidget {
  MobileNumberWidget({super.key, required this.state});

  final PaymentLinkDataState state;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showBottomSheetContact(context,
            state.recordPtpEntity?.allocatedAccountEntity?.contactNumberList);
      },
      child: FcTextField(
        isMandatory: true,
        labelText: kChooseContactNumber,
        hintText: "",
        readOnly: true,
        disabledBackgroundWhite: true,
        editEnabled: false,
        textValue: state.recordPtpEntity?.selectContactEntity?.phoneNumber
                .toString() ??
            "",
        trailingIcon: IconButton(
          icon: Icon(
            FOSIcons.drop_down_down_arrow,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  void _showBottomSheetContact(BuildContext buildContext,
      List<ContactNumberEntity>? listContactsEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: buildContext,
      builder: (context) {
        return ContactNumberListWidget(
          listContactEntity: listContactsEntity ?? [],
          onTapContactItem: (contactNumberEntity, selectedIndex) {
            buildContext.read<PaymentLinkBloc>().add(
                  PaymentLinkFieldChangeEvent(
                    selectContactEntity: contactNumberEntity,
                  ),
                );
          },
        );
      },
    );
  }
}
