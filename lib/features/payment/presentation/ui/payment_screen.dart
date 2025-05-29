import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../widgets/offline_widget.dart";
import "payment_screen_actions.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";

class PaymentScreen extends StatelessWidget {
  final AllocatedAccountEntity allocatedAccountEntity;
  final PaymentScreenActions? paymentScreenActions;
  final bool isSupervisor;
  PaymentScreen(
      {required this.allocatedAccountEntity,
      this.paymentScreenActions,
      this.isSupervisor = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CloudTelephonyBloc(),
      child: PaymentScreenView(
        allocatedAccountEntity: allocatedAccountEntity,
        paymentScreenActions: paymentScreenActions ?? PaymentScreenActions(),
        isSupervisor: isSupervisor,
      ),
    );
  }
}

class PaymentScreenView extends StatelessWidget {
  final AllocatedAccountEntity allocatedAccountEntity;
  final PaymentScreenActions? paymentScreenActions;
  TimerService? timerService;
  final bool isSupervisor;

  PaymentScreenView(
      {required this.allocatedAccountEntity,
      this.paymentScreenActions,
      this.isSupervisor = false});

  // Note:- Call functionality Start
  void showContactListBottomSheet(BuildContext buildContext,
      List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            buildContext.read<CloudTelephonyBloc>().add(
                OnlineOfflineContactsCallEvent(
                    selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
  }

  void _timerCallBack({required BuildContext buildContext, String? callerId}) {
    buildContext
        .read<CloudTelephonyBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _showCallInProgress(String message, BuildContext context) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
        builder: (context) {
          return RecordPtpPage(hpaNumber: hpaNumber);
        }));
  }

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }
  // Note:- Call functionality End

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
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
        } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callStarted) {
          if (timerService == null) {
            timerService = TimerService();
          }
          _showCallInProgress(
              context.allocatedAccountLocalization.callInProgressText, context);
          timerService?.startTimer(
              () =>
                  _timerCallBack(buildContext: context, callerId: state.callId),
              AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        } else if (state.status == CloudTelephonyStateStatus.callInProgress) {
        } else if (state.status == CloudTelephonyStateStatus.callNotConnected) {
          _stopTimer();
          Navigator.pop(context);
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
          _stopTimer();
          Navigator.pop(context);
          _navigateToRecordPTP(state.hpaNumber ?? "");
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {
            _navigateToRecordPTP(state.hpaNumber ?? "");
          }
        }
      }, builder: (context, state) {
        return Stack(
          children: [
            Column(
              children: [
                FutureBuilder<bool>(
                  future: NetworkConnectivityInfo().isInternetAvailable(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else if (snapshot.hasError) {
                      return const SizedBox();
                    } else {
                      return snapshot.requireData
                          ? const SizedBox()
                          : OfflineWidget(localStorage: Storage.localManager);
                    }
                  },
                ),
                SearchWidgetComponent(
                  isDisableSearch: true,
                  hpaNumber: allocatedAccountEntity.loanAccountNumber,
                  label: context.collectionCommonLocalization.hpaText,
                  hint: context
                      .dispositionAndDepositionLocalization.selectHPAText,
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
                            hasLinkedLoan:
                                allocatedAccountEntity.hasLinkedLoan ?? false,
                            loanAccountNumber:
                                allocatedAccountEntity.loanAccountNumber,
                            amount: allocatedAccountEntity.amount,
                            currentDemand: CommonUtils.formatAmountWithCommas(
                                allocatedAccountEntity.currentDemand ?? 0),
                            riskType: allocatedAccountEntity.riskType,
                            dDate: allocatedAccountEntity.dDate,
                            ccReferred: allocatedAccountEntity.ccReferred,
                            openingDPD: allocatedAccountEntity.openingDPD,
                            currentDPD: allocatedAccountEntity.currentDPD,
                            lastEmiDate: allocatedAccountEntity.lastEmiDate,
                            is3BrokenPTP:
                                allocatedAccountEntity.is3BrokenPTP ?? false,
                            caseType:
                                allocatedAccountEntity.caseType ?? CaseType.pd,
                            riskRatingText:
                                allocatedAccountEntity.riskRatingText,
                            riskRatingColor:
                                allocatedAccountEntity.riskRatingColor ??
                                    context.getColor(AppColor.primary_red),
                            penalCharges: allocatedAccountEntity.penalCharges,
                            contactNumberEntity:
                                allocatedAccountEntity.contactNumberList ?? [],
                            onTapCard: () {
                              if (allocatedAccountEntity.allocatedUser ==
                                      true ||
                                  (isSupervisor &&
                                      allocatedAccountEntity
                                              .isAllocatedToMyReportee ==
                                          true)) {
                                paymentScreenActions?.openAccountDetailsScreen(
                                    context,
                                    allocatedAccountEntity:
                                        allocatedAccountEntity);
                              }
                            },
                          ),
                        ],
                      )),
                      Padding(
                        padding: const EdgeInsets.all(Constants.kSize20),
                        child: Row(
                          children: [
                            Expanded(
                                child: OutlinedButtonWidget(
                              key: PaymentScreenWidgetKeys.sendPaymentButton,
                              title: context
                                  .dispositionAndDepositionLocalization
                                  .sendPaymentLinkText,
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
                              key: PaymentScreenWidgetKeys.collectPaymentButton,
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
          ],
        );
      }),
    );
  }
}
