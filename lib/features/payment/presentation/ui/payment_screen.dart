import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "payment_screen_actions.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/components/transperent_loader_widget.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";

class PaymentScreen extends StatelessWidget {
  AllocatedAccountEntity allocatedAccountEntity;
  PaymentScreenActions? paymentScreenActions;

  PaymentScreen(
      {required this.allocatedAccountEntity, this.paymentScreenActions});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CloudTelephonyBloc(),
      child: PaymentScreenView(
        allocatedAccountEntity: allocatedAccountEntity,
        paymentScreenActions: paymentScreenActions ?? PaymentScreenActions(),
      ),
    );
  }
}

class PaymentScreenView extends StatelessWidget {
  AllocatedAccountEntity allocatedAccountEntity;
  PaymentScreenActions? paymentScreenActions;
  TimerService? timerService;

  PaymentScreenView(
      {required this.allocatedAccountEntity, this.paymentScreenActions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: PaymentScreenWidgetKeys.scaffold,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.paymentBottomBarText,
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
            paymentScreenActions?.onBackButtonTap();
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
                      paymentScreenActions?.openRaiseTicketScreen(context);
                    }
                }
              }),
        ],
      ),
      body: BlocConsumer<CloudTelephonyBloc, CloudTelephonyDataState>(
        listener: (context, state) {
          if (state.status == CloudTelephonyStateStatus.failure ||
              state.status == CloudTelephonyStateStatus.callFailure) {
            context.showSnackBarView(
                context.collectionCommonLocalization.failureText);
          } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
            context.showSnackBarView(context
                .collectionCommonLocalization.noContactDetailFoundMessage);
          } else if (state.status ==
              CloudTelephonyStateStatus.noAgentNumberFound) {
            context.showSnackBarView(context
                .collectionCommonLocalization.agentMobileNumberNotFoundText);
          } else if (state.status ==
              CloudTelephonyStateStatus.contactListBottomSheet) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else if (state.status == CloudTelephonyStateStatus.callStarted) {
            if (timerService == null) {
              timerService = TimerService();
            }
            timerService?.startTimer(
                () => _timerCallBack(state.callId, context), kPeriod);
            paymentScreenActions?.showCallInProgressDialog(
                context.allocatedAccountLocalization.callInProgressText,
                context);
          } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
            _stopTimer();
            Navigator.pop(context);
            paymentScreenActions?.openRecordPtpScreen(context,
                allocatedAccountEntity: allocatedAccountEntity,
                isSendPayment: false,
                isCollectPayment: false);
          } else if (state.status ==
              CloudTelephonyStateStatus.callStatusFailure) {
            _stopTimer();
            Navigator.pop(context);
            if (state.hasMultipleContactNumbers ?? false) {
              showContactListBottomSheet(
                  context, state.contactNumberListEntity);
            } else {
              paymentScreenActions?.openRecordPtpScreen(context,
                  allocatedAccountEntity: allocatedAccountEntity,
                  isSendPayment: false,
                  isCollectPayment: false);
            }
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Column(
                children: [
                  SearchWidgetComponent(
                    isDisableSearch: true,
                    hpaNumber: allocatedAccountEntity.loanAccountNumber,
                    label: context.collectionCommonLocalization.hpaText,
                    hint: context.dispositionAndDepositionLocalization.selectHPAText,
                    isOutLinedSearchBox: true,
                  ),
                  SizedBox(height: Constants.kSize10),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                            child: Column(
                          children: [
                            AllocatedAccountCard(
                                key: PaymentScreenWidgetKeys.accountCardKey,
                                accountName: allocatedAccountEntity.accountName,
                                loanAccountNumber:
                                    allocatedAccountEntity.loanAccountNumber,
                                amount: allocatedAccountEntity.amount,
                                currentDemand:
                                    CommonUtils.formatAmountWithCommas(
                                        allocatedAccountEntity.currentDemand ??
                                            0),
                                riskType: allocatedAccountEntity.riskType,
                                dDate: allocatedAccountEntity.dDate,
                                ccReferred: allocatedAccountEntity.ccReferred,
                                openingDPD: allocatedAccountEntity.openingDPD,
                                currentDPD: allocatedAccountEntity.currentDPD,
                                lastEmiDate: allocatedAccountEntity.lastEmiDate,
                                caseType: allocatedAccountEntity.caseType ??
                                    CaseType.PD,
                                riskRatingText:
                                    allocatedAccountEntity.riskRatingText,
                                riskRatingColor:
                                    allocatedAccountEntity.riskRatingColor ??
                                        context.getColor(AppColor.primary_red),
                                onTapCard: () {
                                  if (allocatedAccountEntity.allocatedUser ==
                                      true) {
                                    paymentScreenActions
                                        ?.openAccountDetailsScreen(context,
                                            allocatedAccountEntity:
                                                allocatedAccountEntity);
                                  }
                                },
                                onCallIconTap: () {
                                  if (allocatedAccountEntity
                                          .contactNumberList !=
                                      null) {
                                    context.read<CloudTelephonyBloc>().add(
                                        DecideOnlineCallEvent(
                                            contactNumberEntity:
                                                allocatedAccountEntity
                                                    .contactNumberList!,
                                            hpaNumber: allocatedAccountEntity
                                                .loanAccountNumber));
                                  }
                                }),
                          ],
                        )),
                        Padding(
                          padding: const EdgeInsets.all(Constants.kSize20),
                          child: Row(
                            children: [
                              Expanded(
                                  child: OutlinedButtonWidget(
                                key: PaymentScreenWidgetKeys.sendPaymentButton,
                                title: context.dispositionAndDepositionLocalization.sendPaymentLinkText,
                                onButtonPress: () {
                                  paymentScreenActions?.openRecordPtpScreen(
                                      context,
                                      allocatedAccountEntity:
                                          allocatedAccountEntity,
                                      isSendPayment: true,
                                      isCollectPayment: false);
                                },
                              )),
                              SizedBox(width: Constants.kSize20),
                              Expanded(
                                  child: FilledButtonWidget(
                                key: PaymentScreenWidgetKeys
                                    .collectPaymentButton,
                                onButtonPress: () {
                                  paymentScreenActions?.openRecordPtpScreen(
                                      context,
                                      allocatedAccountEntity:
                                          allocatedAccountEntity,
                                      isSendPayment: false,
                                      isCollectPayment: true);
                                },
                                title: kCollectPayment,
                              )),
                            ],
                          ),
                        ),
                        SizedBox(height: Constants.kSize10),
                      ],
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: state.status ==
                    CloudTelephonyStateStatus.callFunctionLoading,
                child: TransparentLoaderWidget(),
              ),
            ],
          );
        },
      ),
    );
  }

  void showContactListBottomSheet(
      BuildContext ctx, List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: ctx,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            ctx.read<CloudTelephonyBloc>().add(OnlineOfflineContactsCallEvent(
                selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
  }

  void _timerCallBack(String? callerId, context) {
    BlocProvider.of<CloudTelephonyBloc>(context)
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _stopTimer() {
    debugPrint("timerService  $timerService");
    timerService?.cancelTimer();
  }
}
