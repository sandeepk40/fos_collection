import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_blue_plus/flutter_blue_plus.dart";
import "package:visibility_detector/visibility_detector.dart";

import "../../../../../../../core/collection_enums.dart";
import "../../../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_route.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../core/utils/timer_service.dart";
import "../../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../data/model/sme_account_details_request_model.dart";
import "../bloc/sme_account_details_bloc.dart";
import "components/sme_account_details_accordions_widget.dart";
import "sme_account_deatils_screen_actions.dart";
import "package:dynatrace_flutter_plugin/dynatrace_flutter_plugin.dart" as dt;

import "components/sme_customer_details_widget.dart";

class SmeAccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;
  final String? userName;
  final String customerEmail;
  final bool paymentHistoryExpand;

  const SmeAccountDetailsScreen(
      {super.key,
      required this.hpaNumber,
      this.userName,
      required this.customerEmail,
      this.paymentHistoryExpand = false});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SmeAccountDetailsBloc()),
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: SmeAccountDetailsView(
        hpaNumber: hpaNumber,
        userName: userName,
        customerEmail: customerEmail,
        accountDetailsScreenActions: SmeAccountDetailsScreenActions(),
        paymentHistoryExpand: paymentHistoryExpand,
      ),
    );
  }
}

class SmeAccountDetailsView extends StatefulWidget {
  final String hpaNumber;
  final String? userName;
  final String customerEmail;
  final SmeAccountDetailsScreenActions? accountDetailsScreenActions;
  final bool? paymentHistoryExpand;

  const SmeAccountDetailsView(
      {Key? key,
      required this.hpaNumber,
      this.userName,
      required this.customerEmail,
      this.accountDetailsScreenActions,
      this.paymentHistoryExpand})
      : super(key: key);

  @override
  State<SmeAccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<SmeAccountDetailsView> {
  bool showBackToTopButton = false;
  late ScrollController _scrollController;
  TimerService? timerService;
  List<BluetoothDevice> deviceList = [];
  String printerName = "";

  @override
  void initState() {
    super.initState();
    dt.Dynatrace().enterAction("Entered Home Screen");
    BlocProvider.of<SmeAccountDetailsBloc>(context).add(GetAccountDetailsEvent(
        customerEmail: widget.customerEmail,
        accountDetailsRequestModel:
            SmeAccountDetailsRequestModel(hpaNumber: widget.hpaNumber),
        paymentHistoryExpand: widget.paymentHistoryExpand));
    _scrollController = ScrollController()
      ..addListener(() {
        double maxHeight = _scrollController.position.maxScrollExtent >= 100
            ? 100
            : _scrollController.position.maxScrollExtent;
        //TODO remove set state
        setState(() {
          if (_scrollController.offset >= maxHeight) {
            showBackToTopButton = true; // show the back-to-top button
          } else {
            showBackToTopButton = false; // hide the back-to-top button
          }
        });
      });
  }

// This function is triggered when the user presses the back-to-top button
  void scrollToTop() {
    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 500), curve: Curves.linear);
  }

  void _showCallInProgress(String message) {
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

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  // Note:- Call functionality End

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key("SmeAccountDetailsScreen-VD-key"),
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction == 1) {
          context
              .read<SmeAccountDetailsBloc>()
              .add(GetBatteryLevelAccDetailsEvent());
        }
      },
      child: Scaffold(
        backgroundColor: context.getColor(AppColor.primary_background_white),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: showBackToTopButton
            ? Container(
                margin: EdgeInsets.only(right: Constants.kSize8),
                child: FloatingActionButton(
                  key: AccountDetailWidgetKeys.floatingButtonKey,
                  onPressed: scrollToTop,
                  backgroundColor: context.getColor(AppColor.primary_white),
                  foregroundColor: context.getColor(AppColor.secondary_blue),
                  child: Icon(
                    FOSIcons.up_arrow_vector,
                    size: Constants.kSize14,
                  ),
                ),
              )
            : SizedBox(),
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.allocatedAccountLocalization.accountDetailsText,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          trailingIcons: <Widget>[
            FutureBuilder<bool>(
              future: CommonUtils.getNetworkStatus(),
              builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
                return BlocBuilder<SmeAccountDetailsBloc,
                    AccountDetailsDataState>(
                  builder: (context, state) {
                    return kebabMenuButton(
                      key: GlobalKey(),
                      menuOptions: [
                        MenuOptionModel(
                            menuType: MenuOptions.raiseATicket,
                            isEnabled: true,
                            index: 0),
                      ],
                      popList: [],
                      onItemSelected: (onItemSelected) {
                        switch (onItemSelected) {
                          case 0:
                            {
                              collectionGlobalNavigatorKey.currentState?.push(
                                  MaterialPageRoute(
                                      settings: RouteSettings(
                                          name:
                                              AppRouteNames.raiseATicketScreen),
                                      builder: (context) {
                                        return RaiseATicketScreen();
                                      }));
                            }
                            break;
                        }
                      },
                    );
                  },
                );
              },
            ),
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
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 360,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            context
                                .getAsset(AppAsset.offer_details_background)
                                .toString(),
                            package: "dls"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
                    listener: (context, state) {
                      if (state.status ==
                          CloudTelephonyStateStatus.contactListBottomSheet) {
                        showContactListBottomSheet(
                            context, state.contactNumberListEntity);
                      } else if (state.status ==
                          CloudTelephonyStateStatus.noDataFound) {
                        context.showSnackBarView(state.message.toString());
                      } else if (state.status ==
                          CloudTelephonyStateStatus.callStarted) {
                        if (timerService == null) {
                          timerService = TimerService();
                        }
                        _showCallInProgress(context
                            .allocatedAccountLocalization.callInProgressText);
                        timerService?.startTimer(
                            () => _timerCallBack(
                                buildContext: context, callerId: state.callId),
                            AllocatedAccountsConstants
                                .kFrequencyForPeriodicCall);
                      } else if (state.status ==
                          CloudTelephonyStateStatus.callInProgress) {
                      } else if (state.status ==
                          CloudTelephonyStateStatus.callNotConnected) {
                        _stopTimer();
                        Navigator.pop(context);
                        context.showSnackBarView(state.message.toString());
                      } else if (state.status ==
                          CloudTelephonyStateStatus.callCompleted) {
                        _stopTimer();
                        Navigator.pop(context);
                        widget.accountDetailsScreenActions
                            ?.navigateToRecordPTP(state.hpaNumber ?? "");
                      } else if (state.status ==
                          CloudTelephonyStateStatus.callStatusFailure) {
                        _stopTimer();
                        Navigator.pop(context);
                        if (state.hasMultipleContactNumbers ?? false) {
                          showContactListBottomSheet(
                              context, state.contactNumberListEntity);
                        } else {
                          widget.accountDetailsScreenActions
                              ?.navigateToRecordPTP(state.hpaNumber ?? "");
                        }
                      }
                    },
                    child: BlocBuilder<SmeAccountDetailsBloc,
                        AccountDetailsDataState>(
                      buildWhen: (preState, currentState) {
                        return (currentState.status != null &&
                            (currentState.status ==
                                    AccountDetailStatus.accountDetailsSuccess ||
                                currentState.status ==
                                    AccountDetailStatus.loading ||
                                currentState.status ==
                                    AccountDetailStatus.initial ||
                                currentState.status ==
                                    AccountDetailStatus.accountDetailsFailure ||
                                currentState.status ==
                                    AccountDetailStatus
                                        .alertExpansionCollapse));
                      },
                      builder: (BuildContext context, state) {
                        if (state.status == AccountDetailStatus.loading ||
                            state.status == AccountDetailStatus.initial) {
                          return Positioned.fill(
                            child: Container(
                              height: double.infinity,
                              padding: const EdgeInsets.all(Constants.kSize24),
                              child: Center(
                                child: ImageViewWidget(
                                  asset: AppAsset.circular_loader,
                                  height: Constants.kSize60,
                                  width: Constants.kSize60,
                                ),
                              ),
                            ),
                          );
                        } else if (state.status ==
                            AccountDetailStatus.accountDetailsFailure) {
                          return Positioned.fill(
                            child: Center(
                              child: Text(
                                context
                                    .collectionCommonLocalization.failureText,
                                style: TextStyle(
                                    color: context.getColor(
                                      AppColor.primary_disabled_grey,
                                    ),
                                    fontSize: Constants.kSize16),
                              ),
                            ),
                          );
                        } else if (state.status ==
                                AccountDetailStatus.accountDetailsSuccess ||
                            state.status ==
                                AccountDetailStatus.alertExpansionCollapse) {
                          return Container(
                            padding: const EdgeInsets.all(Constants.kSize24),
                            child: Column(
                              children: [
                                SmeCustomerDetailsWidget(
                                  accountDetailsEntity:
                                      state.accountDetailsEntity!,
                                  hpaNumber: widget.hpaNumber,
                                  userName: widget.userName,
                                  onActionTap: (actionType) {
                                    switch (actionType) {
                                      case ContactActionItemType.call:
                                        {
                                          context
                                              .read<CloudTelephonyBloc>()
                                              .add(DecideOnlineCallEvent(
                                                  contactNumberEntity: state
                                                          .accountDetailsEntity
                                                          ?.borrowerDetailsEntity
                                                          ?.contactNumbers ??
                                                      [],
                                                  hpaNumber: widget.hpaNumber));
                                        }
                                        break;
                                      case ContactActionItemType.recordPTPMOM:
                                        performActionOnClick(
                                            actionItemType: actionType,
                                            buildContext: context,
                                            hpaNumber: widget.hpaNumber,
                                            allocatedToCurrentUser: state
                                                .accountDetailsEntity
                                                ?.allocatedToCurrentUser);
                                        break;
                                      default:
                                        break;
                                    }
                                  },
                                ),
                                const SizedBox(
                                  height: Constants.kPadding24,
                                ),
                                SmeAccountDetailsAccordionsWidget(
                                  entity: state.accountDetailsEntity!,
                                ),
                                const SizedBox(
                                  height: Constants.kSize48,
                                ),
                              ],
                            ),
                          );
                        }
                        return SizedBox();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic>? performActionOnClick(
      {required ContactActionItemType? actionItemType,
      required BuildContext buildContext,
      required String? hpaNumber,
      required bool? allocatedToCurrentUser,
      bool? isOffline}) {
    switch (actionItemType) {
      case ContactActionItemType.recordPTPMOM:
        widget.accountDetailsScreenActions?.recordPTPButtonTapped(
            context: context,
            hpaNumber: hpaNumber ?? "",
            allocatedToCurrentUser: allocatedToCurrentUser ?? true,
            customerEmail: widget.customerEmail);
        break;
      default:
        return null;
    }
    return null;
  }
}
