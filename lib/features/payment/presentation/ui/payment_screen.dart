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
import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/components/transperent_loader_widget.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/components/search_widget_component.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../accounts/allocated_accounts/presentation/ui/components/allocated_account_card.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";

class PaymentScreen extends StatelessWidget {
  AllocatedAccountEntity allocatedAccountEntity;
  TimerService? timerService;

  PaymentScreen({required this.allocatedAccountEntity});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CloudTelephonyBloc(),
      child: Scaffold(
        key: const ValueKey("k_record_ptp_mom_scaffold"),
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
              collectionGlobalNavigatorKey.currentState?.pop();
            },
          ),
          trailingIcons: <Widget>[
            kebabMenuButton(
                key: GlobalKey(),
                popList: [
                  context.collectionCommonLocalization.raiseATicketText
                ],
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
        body: BlocConsumer<CloudTelephonyBloc, CloudTelephonyDataState>(
          listener: (context, state) {
            if (state.status == CloudTelephonyStateStatus.failure ||
                state.status == CloudTelephonyStateStatus.callFailure) {
              context.showSnackBarView(state.message ??
                  context.collectionCommonLocalization.failureText);
            } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
              context.showSnackBarView(state.message.toString());
            } else if (state.status ==
                CloudTelephonyStateStatus.contactListBottomSheet) {
              showContactListBottomSheet(
                  context, state.contactNumberListEntity);
            } else if (state.status == CloudTelephonyStateStatus.callStarted) {
              if (timerService == null) {
                timerService = TimerService();
              }
              timerService?.startTimer(
                  () => _timerCallBack(state.callId, context), 20);
              _showCallInProgress(
                  context.allocatedAccountLocalization.callInProgressText,
                  context);
            } else if (state.status ==
                CloudTelephonyStateStatus.callInProgress) {

            } else if (state.status ==
                CloudTelephonyStateStatus.callCompleted) {
              _stopTimer();
              Navigator.pop(context);

              ///_navigateToRecordPTP(state.hpaNumber ?? "");
            } else if (state.status ==
                CloudTelephonyStateStatus.callStatusFailure) {
              _stopTimer();
              Navigator.pop(context);
              if (state.hasMultipleContactNumbers ?? false) {
                showContactListBottomSheet(
                    context, state.contactNumberListEntity);
              } else {
                ///_navigateToRecordPTP(state.hpaNumber ?? "");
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
                      hint: kSelectHpa,
                      label: kHpa,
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
                                  accountName: allocatedAccountEntity.accountName,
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
                                      collectionGlobalNavigatorKey.currentState
                                          ?.push(
                                              MaterialPageRoute(builder: (context) {
                                        return AccountDetailsScreen(
                                          hpaNumber: allocatedAccountEntity
                                              .loanAccountNumber,
                                          contactNumbers: [],
                                          customerEmail: allocatedAccountEntity
                                                  .customerEmail ??
                                              "",
                                        );
                                      }));
                                    }
                                  },
                                  onCallIconTap: () {
                                    if (allocatedAccountEntity.contactNumberList !=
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
                                  title: kSendPaymentLink,
                                  onButtonPress: () {
                                    openRecordPtpScreen(
                                        isSendPayment: true,
                                        isCollectPayment: false);
                                  },
                                )),
                                SizedBox(width: Constants.kSize20),
                                Expanded(
                                    child: FilledButtonWidget(
                                  onButtonPress: () {
                                    openRecordPtpScreen(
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
                  visible:
                  state.status == CloudTelephonyStateStatus.callFunctionLoading,
                  child: TransparentLoaderWidget(),
                ),
              ],
            );
          },
        ),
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
    //TODO: Check how to cancel timer
    debugPrint("timerService Allocated Account $timerService");
    //if (timerService != null) {
    timerService?.cancelTimer();
    // }
  }

  void _showCallInProgress(String message, context) {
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

  void openRecordPtpScreen({bool? isSendPayment, bool? isCollectPayment}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc()
          ..add(GetAllocatedAccountEvent(
              hpaNumber: allocatedAccountEntity.loanAccountNumber,
              isAllocatedUser: allocatedAccountEntity.allocatedUser ?? true,
              isSendPaymentLinkStatus: isSendPayment,
              isCollectPaymentStatus: isCollectPayment)),
        child: RecordPtpScreen(),
      );
    }));
  }
}
