import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "dart:io";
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
import "package:localization/localization.dart";
import "package:path_provider/path_provider.dart";
import "package:url_launcher/url_launcher.dart";
import "package:visibility_detector/visibility_detector.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../../network/network_service.dart";
import "../../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/add_address/presentation/ui/add_address_screen.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../common/components/contact_number_list_widget.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../common/services/domain/repository/battery_manager.dart";
import "../../../../common/user/data/datasource/remote/user_info_api.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
import "../../../../common/utils/battery_status_dialog_helper.dart";
import "../../../../nach/domain/entities/nach_enums.dart";
import "../../../../nach/domain/entities/verify_account_status_response_entity.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../nach/nach_constants.dart";
import "../../../../nach/nach_widget_keys.dart";
import "../../../../nach/presentation/ui/ach_mandate_screen.dart";
import "../../../../nach/presentation/ui/components/nach_status_dialog_widget.dart";
import "../../../../nach/presentation/ui/select_bank_account_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../linked_loan/presentation/ui/linked_loan_screen.dart";
import "../../data/model/account_details_request_model.dart";
import "../../domain/entities/account_details_entity.dart";
import "../../domain/entities/contact_address_entity.dart";
import "../../domain/entities/loan_bank_account_entity.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../bloc/account_details_bloc.dart";
import "account_deatils_screen_actions.dart";
import "components/device_list_widget.dart";
import "components/account_details_accordions_widget.dart";
import "components/address_list_bottom_sheet.dart";
import "components/customer_details_widget.dart";
import "components/no_contact_number_found_bottomsheet.dart";
import "view_legal_history_screen.dart";
import "package:dynatrace_flutter_plugin/dynatrace_flutter_plugin.dart" as dt;

class AccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> contactNumbers;
  final List<AddressEntity> contactAddresses;
  final String? userName;
  final String customerEmail;
  final bool paymentHistoryExpand;

  const AccountDetailsScreen(
      {super.key,
      required this.hpaNumber,
      required this.contactNumbers,
      this.userName,
      required this.customerEmail,
      required this.contactAddresses,
      this.paymentHistoryExpand = false});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AccountDetailsBloc()),
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: AccountDetailsView(
        hpaNumber: hpaNumber,
        listContactNumber: contactNumbers,
        userName: userName,
        customerEmail: customerEmail,
        contactAddresses: contactAddresses,
        accountDetailsScreenActions: AccountDetailsScreenActions(),
        paymentHistoryExpand: paymentHistoryExpand,
      ),
    );
  }
}

class AccountDetailsView extends StatefulWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> listContactNumber;
  final List<AddressEntity> contactAddresses;
  final String? userName;
  final String customerEmail;
  final AccountDetailsScreenActions? accountDetailsScreenActions;
  final bool? paymentHistoryExpand;

  const AccountDetailsView(
      {Key? key,
      required this.hpaNumber,
      required this.listContactNumber,
      this.userName,
      required this.customerEmail,
      required this.contactAddresses,
      this.accountDetailsScreenActions,
      this.paymentHistoryExpand})
      : super(key: key);

  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
  bool showBackToTopButton = false;
  late ScrollController _scrollController;
  TimerService? timerService;
  List<BluetoothDevice> deviceList = [];
  String printerName = "";
  bool _isAlertListExpanded = false;

  void _toggleViewMoreLessAlerts() {
    BlocProvider.of<AccountDetailsBloc>(context)
        .add(ViewMoreOrLessEvent(isAlertListExpanded: _isAlertListExpanded));
  }

  Future<void> startScanning() async {
    await FlutterBluePlus.bondedDevices.then((value) {
      for (var element in value) {
        setState(() {
          if (element.platformName.startsWith(kVisiontekPrefix) ||
              element.platformName.startsWith(kEvolutePrefix)) {
            deviceList.add(element);
          }
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    dt.Dynatrace().enterAction("Entered Home Screen");
    activateBluetooth();
    BlocProvider.of<AccountDetailsBloc>(context).add(GetAccountDetailsEvent(
        listContactNumbers: widget.listContactNumber,
        customerEmail: widget.customerEmail,
        accountDetailsRequestModel:
            AccountDetailsRequestModel(hpaNumber: widget.hpaNumber),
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
    deleteLegalDocsFromCache();
  }

  Future<void> deleteLegalDocsFromCache() async {
    try {
      final dir = await getTemporaryDirectory();
      final docsDir = Directory("${dir.path}/$kAccountDetailsDocFolder");
      if (docsDir.existsSync()) {
        await docsDir.delete(recursive: true);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> activateBluetooth() async {
    try {
      if (Platform.isAndroid) {
        await FlutterBluePlus.turnOn();
        startScanning();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

// This function is triggered when the user presses the back-to-top button
  void scrollToTop() {
    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 500), curve: Curves.linear);
  }

  void scrollToVehicleDetails(
      BuildContext context, AccountDetailsDataState? state) {
    final height = (state?.alerts?.length ?? 0) > 4 ? 400 : 500;
    _scrollController.animateTo(height.toDouble(),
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
      key: Key("AccountDetailsScreen-VD-key"),
      onVisibilityChanged: (VisibilityInfo info) {
        if (info.visibleFraction == 1) {
          context
              .read<AccountDetailsBloc>()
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
                return BlocBuilder<AccountDetailsBloc, AccountDetailsDataState>(
                  builder: (context, state) {
                    return kebabMenuButton(
                      key: GlobalKey(),
                      menuOptions: [
                        MenuOptionModel(
                            menuType: MenuOptions.raiseATicket,
                            isEnabled: true,
                            index: 0),
                        MenuOptionModel(
                            menuType: MenuOptions.addContactNumber,
                            isEnabled: (state.isAddContact ?? false) &&
                                (snapshot.data ?? false),
                            index: 1),
                        MenuOptionModel(
                            menuType: MenuOptions.addAddress,
                            isEnabled: (state.isAddAddress ?? false) &&
                                (snapshot.data ?? false),
                            index: 2),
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
                          case 1:
                            {
                              _navigateToAddNewContactScreen(state: state);
                              break;
                            }
                          case 2:
                            {
                              collectionGlobalNavigatorKey.currentState
                                  ?.push(MaterialPageRoute(
                                      settings: RouteSettings(
                                          name: AppRouteNames.addAddressScreen),
                                      builder: (buildContext) {
                                        return AddAddressScreen(
                                          addressType: CommonUtils
                                              .getAddressTypeNotAddedAccountDetails(
                                                  state
                                                      .accountDetailsEntity
                                                      ?.borrowerDetailsEntity
                                                      ?.contactAddress),
                                          phoneNumber: CommonUtils
                                              .getPrimaryContactNumberAccountDetails(
                                                  state
                                                      .accountDetailsEntity
                                                      ?.borrowerDetailsEntity
                                                      ?.contactNumbers),
                                          hpaNumber: widget.hpaNumber,
                                          clusterId: state
                                                  .accountDetailsEntity
                                                  ?.customerDetailsEntity
                                                  ?.clusterId ??
                                              "",
                                          email: widget.customerEmail,
                                        );
                                      }))
                                  .then(
                                (value) {
                                  if (value != null) {
                                    context.read<AccountDetailsBloc>().add(
                                          GetAccountDetailsEvent(
                                            listContactNumbers:
                                                widget.listContactNumber,
                                            customerEmail: widget.customerEmail,
                                            accountDetailsRequestModel:
                                                AccountDetailsRequestModel(
                                              hpaNumber: widget.hpaNumber,
                                            ),
                                          ),
                                        );
                                  }
                                },
                              );
                              break;
                            }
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
                  MultiBlocListener(
                    listeners: [
                      BlocListener<AccountDetailsBloc, AccountDetailsDataState>(
                          listener: (context, state) {
                        var msg = "";
                        if (state.status ==
                            AccountDetailStatus.resendReceiptLoading) {
                          _showCallInProgress(
                            context
                                .allocatedAccountLocalization.resendReceiptText,
                          );
                        } else if (state.status ==
                                AccountDetailStatus.resendReceiptSuccess ||
                            state.status ==
                                AccountDetailStatus.resendReceiptFailure) {
                          Navigator.pop(context);
                          _resendReceiptDialogPopup(state.accountDetailsAlert);
                        } else if (state.status ==
                            AccountDetailStatus.printReceiptLoading) {
                          _showCallInProgress(
                            "Printing receipt",
                          );
                        } else if (state.status ==
                            AccountDetailStatus.printReceiptSuccess) {
                          Navigator.pop(context);
                        } else if (state.status ==
                            AccountDetailStatus.launchApplicationForContact) {
                          context.read<AccountDetailsBloc>().add(
                              LaunchContactApplicationClickEvent(
                                  contactNumberEntity:
                                      state.contactNumberListEntity.first,
                                  contactActionItemType: state.actionType));
                        } else if (state.status ==
                            AccountDetailStatus.noMobileNumberFound) {
                          noContactNumberBottomSheet(
                              context, state.actionType, state);
                        } else if (state.status ==
                            AccountDetailStatus.latLongLoading) {
                          _showCallInProgress(
                              context.allocatedAccountLocalization.loadingText);
                        } else if (state.status ==
                            AccountDetailStatus.legalHistoryLoading) {
                          _showCallInProgress(
                              context.allocatedAccountLocalization.loadingText);
                        } else if (state.status ==
                            AccountDetailStatus.getStatCardLoading) {
                          _showCallInProgress(
                              context.allocatedAccountLocalization.loadingText);
                        } else if (state.status ==
                            AccountDetailStatus.latLongSuccess) {
                          Navigator.pop(context);
                          openMap(context, state.latitude ?? 0.0,
                              state.longitude ?? 0.0);
                        } else if (state.status ==
                            AccountDetailStatus.latLongFailure) {
                          Navigator.pop(context);
                          bottomSheetScaffoldKey.currentState?.context
                              .showSnackBarView(state.errorMessage ?? "");
                        } else if (state.status ==
                            AccountDetailStatus.showBottomSheet) {
                          performActionOnClick(
                            actionItemType: state.actionType,
                            buildContext: context,
                            hpaNumber: widget.hpaNumber,
                            allocatedToCurrentUser: state
                                .accountDetailsEntity?.allocatedToCurrentUser,
                            listContactNumberEntity:
                                state.contactNumberListEntity,
                          );
                        } else if (state.status ==
                            AccountDetailStatus.legalHistorySuccess) {
                          Navigator.pop(context);
                          collectionGlobalNavigatorKey.currentState
                              ?.push(
                                MaterialPageRoute(
                                  settings: RouteSettings(
                                      name:
                                          AppRouteNames.viewLegalHistoryScreen),
                                  builder: (context) {
                                    return ViewLegalHistoryScreen(
                                      fileDataList: state.legalHistoryDocs,
                                      pdfFileDataList:
                                          state.legalHistoryPDFDocs,
                                      legalHistoryTitle: state.docSubType ??
                                          context.allocatedAccountLocalization
                                              .legalHistoryLabelText,
                                    );
                                  },
                                ),
                              )
                              .then((value) => context
                                  .read<AccountDetailsBloc>()
                                  .add(ResetStateEvent()));
                        } else if (state.status ==
                            AccountDetailStatus.legalHistoryFailure) {
                          Navigator.pop(context);
                          _legalHistoryDialogPopup(state.accountDetailsAlert);
                        } else if (state.status ==
                            AccountDetailStatus.getStatCardSuccess) {
                          Navigator.pop(context);
                          collectionGlobalNavigatorKey.currentState
                              ?.push(
                            MaterialPageRoute(
                              settings: RouteSettings(
                                  name: AppRouteNames.attachmentViewerScreen),
                              builder: (context) {
                                return AttachmentViewerScreen(
                                    fileType: state.docType ?? FileType.pdf,
                                    base64Data: state.statCardData ?? "",
                                    fileName: state.fileName ?? "");
                              },
                            ),
                          )
                              .then((value) {
                            context
                                .read<AccountDetailsBloc>()
                                .add(ResetStateEvent());
                          });
                        } else if (state.status ==
                            AccountDetailStatus.getStatCardFailure) {
                          Navigator.pop(context);
                          _showPopup(
                            context,
                            state.errorMessage ??
                                context
                                    .collectionCommonLocalization.failureText,
                          );
                        } else if (state.status ==
                            AccountDetailStatus.alertExpansionCollapse) {
                          _isAlertListExpanded =
                              state.isAlertListExpanded ?? false;
                        } else if (state.status ==
                            AccountDetailStatus.pennyDropNameMatchSuccess) {
                          Navigator.of(context).pop();
                          _pennyDropPopup(context,
                              nameMatchResponseEntity:
                                  state.nameMatchResponseEntity,
                              accountState: state);
                        } else if (state.status ==
                            AccountDetailStatus.pennyDropFailure) {
                          Navigator.of(context).pop();
                          _pennyDropPopup(context,
                              errorMessage: context
                                  .allocatedAccountLocalization.technicalError,
                              accountState: state);
                        }

                        if (msg != "") {
                          var snackBar = SnackBar(content: Text(msg));
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        }
                        if (state.accountDetailsListener ==
                            AccountDetailsListener.lowBatteryLevelWarning) {
                          BatteryStatusDialogHelper.showLowBatteryDialog(
                              buildContext: context,
                              batteryLevelStatus: BatteryLevelStatus.warning);
                        } else if (state.accountDetailsListener ==
                            AccountDetailsListener.lowBatteryLevelDanger) {
                          BatteryStatusDialogHelper.showLowBatteryDialog(
                              buildContext: context,
                              batteryLevelStatus: BatteryLevelStatus.danger);
                        }
                      }),
                      BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
                        listener: (context, state) {
                          if (state.status ==
                              CloudTelephonyStateStatus
                                  .contactListBottomSheet) {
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
                                .allocatedAccountLocalization
                                .callInProgressText);
                            timerService?.startTimer(
                                () => _timerCallBack(
                                    buildContext: context,
                                    callerId: state.callId),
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
                      ),
                    ],
                    child: BlocBuilder<AccountDetailsBloc,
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
                                CustomerDetailsWidget(
                                  accountDetailsEntity:
                                      state.accountDetailsEntity!,
                                  hpaNumber: widget.hpaNumber,
                                  userName: widget.userName,
                                  listContactNumber: widget.listContactNumber,
                                  onActionTap: (actionType) {
                                    switch (actionType) {
                                      case ContactActionItemType.call:
                                        {
                                          context
                                              .read<CloudTelephonyBloc>()
                                              .add(DecideOnlineCallEvent(
                                                  contactNumberEntity:
                                                      widget.listContactNumber,
                                                  hpaNumber: widget.hpaNumber));
                                        }
                                        break;
                                      case ContactActionItemType.whatsApp:
                                        {
                                          context
                                              .read<AccountDetailsBloc>()
                                              .add(ContactApplicationClickEvent(
                                                  contactList:
                                                      widget.listContactNumber,
                                                  contactActionItemType:
                                                      actionType,
                                                  hpaNumber: widget.hpaNumber));
                                        }
                                        break;
                                      case ContactActionItemType.sms:
                                        {
                                          context
                                              .read<AccountDetailsBloc>()
                                              .add(ContactApplicationClickEvent(
                                                  contactList:
                                                      widget.listContactNumber,
                                                  contactActionItemType:
                                                      actionType,
                                                  hpaNumber: widget.hpaNumber));
                                        }

                                        break;
                                      case ContactActionItemType.location:
                                        performActionOnClick(
                                            actionItemType: actionType,
                                            buildContext: context,
                                            hpaNumber: widget.hpaNumber,
                                            allocatedToCurrentUser: state
                                                .accountDetailsEntity
                                                ?.allocatedToCurrentUser,
                                            contactAddressListEntity: state
                                                .accountDetailsEntity
                                                ?.borrowerDetailsEntity
                                                ?.contactAddress,
                                            isOffline: state
                                                .accountDetailsEntity
                                                ?.isOffline);
                                        break;
                                      case ContactActionItemType.viewStatCard:
                                        performActionOnClick(
                                            actionItemType: actionType,
                                            buildContext: context,
                                            hpaNumber: widget.hpaNumber,
                                            allocatedToCurrentUser: state
                                                .accountDetailsEntity
                                                ?.allocatedToCurrentUser);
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
                                      case ContactActionItemType.collectPayment:
                                        performActionOnClick(
                                            actionItemType: actionType,
                                            buildContext: context,
                                            hpaNumber: widget.hpaNumber,
                                            allocatedToCurrentUser: state
                                                .accountDetailsEntity!
                                                .allocatedToCurrentUser);
                                        break;
                                      case ContactActionItemType.paymentLink:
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
                                  onAlertTap: (alertType) {
                                    switch (alertType) {
                                      case AlertType.linkedLoans:
                                        if (UserSessionInfo()
                                            .userInfoEntity
                                            .isUserHasLimitedAccess) {
                                          return;
                                        }
                                        _openLinkedLoansPage(
                                            state.accountDetailsEntity);
                                        break;
                                      case AlertType.rcUpdateStatus:
                                        scrollToVehicleDetails(context, state);
                                        break;
                                      case AlertType.nachStatus:
                                        if (state.accountDetailsEntity
                                                ?.isOffline ??
                                            false) {
                                          return;
                                        }
                                        _actionsOnNACHAlert(
                                            state.accountDetailsEntity);
                                        break;

                                      case AlertType.settlement:
                                      case AlertType.preApprovedSettlement:
                                      case AlertType.none:
                                      case AlertType.legalInitiated:
                                      case AlertType.repossessStatus:
                                      case AlertType.aicPendingStatus:
                                        break;
                                    }
                                  },
                                  isExpanded:
                                      state.isAlertListExpanded ?? false,
                                  onAlertListToggle: _toggleViewMoreLessAlerts,
                                ),
                                const SizedBox(
                                  height: Constants.kPadding24,
                                ),
                                AccountDetailsAccordionsWidget(
                                  entity: state.accountDetailsEntity!,
                                  listContactNumber: widget.listContactNumber,
                                  printData: (itemEntity, historyEntity) async {
                                    if (deviceList.isNotEmpty) {
                                      if (deviceList.length == 1) {
                                        BlocProvider.of<AccountDetailsBloc>(
                                                context)
                                            .add(PrintDataEvent(
                                                printerName: deviceList
                                                    .first.platformName,
                                                printerId: deviceList
                                                    .first.remoteId
                                                    .toString(),
                                                historyEntity: historyEntity,
                                                itemEntity: itemEntity));
                                      } else {
                                        //open bottom sheet
                                        showModalBottomSheet<String>(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return DeviceListWidget(
                                              deviceList: deviceList,
                                              onDeviceSelected:
                                                  (name, id, context) {
                                                Navigator.of(context).pop(name);
                                              },
                                            );
                                          },
                                        ).then((value) async {
                                          debugPrint(value);
                                          if (value != null) {
                                            BlocProvider.of<AccountDetailsBloc>(
                                                    context)
                                                .add(PrintDataEvent(
                                                    printerName: deviceList
                                                        .firstWhere((element) =>
                                                            element.platformName
                                                                .contains(
                                                                    value))
                                                        .platformName,
                                                    printerId: deviceList
                                                        .firstWhere((element) =>
                                                            element.platformName
                                                                .contains(
                                                                    value))
                                                        .remoteId
                                                        .toString(),
                                                    historyEntity:
                                                        historyEntity,
                                                    itemEntity: itemEntity));
                                          } else {}
                                        });
                                      }
                                    } else {
                                      var snackBar = SnackBar(
                                          content: Text(" Printer not paired"));
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(snackBar);
                                    }
                                  },
                                  onPennyDropYesButtonTapped:
                                      (PaymentHistoryEntity?
                                          paymentHistoryEntity) {
                                    _showPleaseWaitDialog(
                                        message: NACHConstants.kPleaseWait,
                                        buildContext: context);
                                    BlocProvider.of<AccountDetailsBloc>(context)
                                        .add(PennyDropEvent(
                                            paymentHistoryEntity:
                                                paymentHistoryEntity));
                                  },
                                  viewReceiptCallback: (itemEntity) async {
                                    BlocProvider.of<AccountDetailsBloc>(context)
                                        .add(ViewReceiptEvent(
                                      itemEntity: itemEntity,
                                    ));
                                  },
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

  void _resendReceiptDialogPopup(AccountDetailsAlert? alert) {
    if (alert != null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return CustomDialogBoxWidget(
            key: ValueKey("k_DialogBoxWidget_OnResendReceipt"),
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
            },
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.of(context).pop();
            },
          );
        },
        barrierDismissible: false,
      );
    }
  }

  void _showPopup(
    BuildContext context,
    String errorMessage,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          image: AppAsset.technical_error,
          title: errorMessage,
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _legalHistoryDialogPopup(AccountDetailsAlert? alert) {
    if (alert != null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return CustomDialogBoxWidget(
            key: ValueKey("k_DialogBoxWidget_OnLegalHistory"),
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
            },
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.of(context).pop();
            },
          );
        },
        barrierDismissible: false,
      );
    }
  }

  void _showAddressListBottomSheet(BuildContext buildContext,
      List<ContactAddressEntity>? contactAddressListEntity, bool? isOffline) {
    List<ContactAddressEntity> addressList = [];
    if (isOffline ?? false) {
      addressList = widget.contactAddresses
          .map((e) => ContactAddressEntity(
              type: e.primaryBorrowerAddressType,
              addressLine1: e.addressLine1,
              addressLine2: e.addressLine2,
              city: e.city,
              state: e.state,
              isAddressValid: e.isAddressValid))
          .toList();
    } else {
      addressList = contactAddressListEntity ?? [];
    }

    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: buildContext,
      builder: (context) {
        return AddressListBottomSheet(
          isEnable: !(isOffline ?? false),
          contactAddressListEntity: addressList,
          onNavigateButtonTap: (selectedAddress) {
            if (selectedAddress?.isNotEmpty ?? false) {
              buildContext
                  .read<AccountDetailsBloc>()
                  .add(GetLatLongEvent(address: selectedAddress ?? ""));
            }
          },
        );
      },
    );
  }

  Future<void> openMap(BuildContext context, double lat, double lng) async {
    String url = "";
    String urlAppleMaps = "";
    if (Platform.isAndroid) {
      url = "$kAndroidGoogleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await launchUrl(Uri.parse(kGoogleMapsPlayStoreUrl));
      }
    } else {
      urlAppleMaps = "$kAppleMapsUrl$lat,$lng";
      url = "$kAppleGooleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else {
        await launchUrl(Uri.parse(kAppleGoolgeMapsAppStoreUrl));
      }
    }
  }

  void noContactNumberBottomSheet(
      BuildContext buildContext,
      ContactActionItemType? contactActionItemType,
      AccountDetailsDataState state) {
    showModalBottomSheet<void>(
      isDismissible: false,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Constants.kSize12),
        ),
      ),
      context: context,
      builder: (BuildContext context) {
        return NoContactBottomsheet(
          contactActionItemType:
              contactActionItemType ?? ContactActionItemType.whatsApp,
          onTapAddNumber: () {
            Navigator.of(context).pop();
            _navigateToAddNewContactScreen(state: state);
          },
        );
      },
    );
  }

  void _navigateToAddNewContactScreen(
      {required AccountDetailsDataState state}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.addContactScreen),
            builder: (context) {
              return AddContactScreen(
                  primaryAddressEntity:
                      CommonUtils.getPrimaryAddressAccountDetails(state
                          .accountDetailsEntity
                          ?.borrowerDetailsEntity
                          ?.contactAddress),
                  hpaNumber: widget.hpaNumber,
                  contactNumberList: state.accountDetailsEntity
                      ?.borrowerDetailsEntity?.contactNumbers);
            }))
        .then((value) {
      if (value != null) {
        context.read<AccountDetailsBloc>().add(GetAccountDetailsEvent(
            listContactNumbers: widget.listContactNumber,
            customerEmail: widget.customerEmail,
            accountDetailsRequestModel:
                AccountDetailsRequestModel(hpaNumber: widget.hpaNumber)));
      }
    });
  }

  void listOfContactNumberBottomSheet(
      BuildContext buildContext,
      List<ContactNumberEntity>? contactNumberListEntity,
      ContactActionItemType? contactActionItemType) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactNumberListWidget(
            contactActionItemType: contactActionItemType,
            listContactEntity: contactNumberListEntity,
            onTapContactItem: (contactNumberEntity, index) {
              buildContext.read<AccountDetailsBloc>().add(
                  LaunchContactApplicationClickEvent(
                      contactNumberEntity: contactNumberEntity,
                      contactActionItemType: contactActionItemType));
            });
      },
    );
  }

  Future<dynamic>? performActionOnClick(
      {required ContactActionItemType? actionItemType,
      required BuildContext buildContext,
      required String? hpaNumber,
      required bool? allocatedToCurrentUser,
      List<ContactNumberEntity>? listContactNumberEntity,
      List<ContactAddressEntity>? contactAddressListEntity,
      bool? isOffline}) async {
    switch (actionItemType) {
      case ContactActionItemType.sms:
        listOfContactNumberBottomSheet(
            buildContext, listContactNumberEntity, actionItemType);
        break;
      case ContactActionItemType.whatsApp:
        listOfContactNumberBottomSheet(
            buildContext, listContactNumberEntity, actionItemType);
        break;
      case ContactActionItemType.call:
        break;
      case ContactActionItemType.location:
        _showAddressListBottomSheet(
            buildContext, contactAddressListEntity, isOffline);
        break;
      case ContactActionItemType.viewStatCard:
        context
            .read<AccountDetailsBloc>()
            .add(GetStatCardClickEvent(hpaNumber: widget.hpaNumber));
        break;
      case ContactActionItemType.recordPTPMOM:
        widget.accountDetailsScreenActions?.recordPTPButtonTapped(
            context: context,
            hpaNumber: hpaNumber ?? "",
            allocatedToCurrentUser: allocatedToCurrentUser ?? true,
            listContactNumber: widget.listContactNumber,
            customerEmail: widget.customerEmail);
        break;
      case ContactActionItemType.collectPayment:
        widget.accountDetailsScreenActions?.collectPaymentButtonTapped(
            context: context,
            hpaNumber: hpaNumber ?? "",
            allocatedToCurrentUser: allocatedToCurrentUser ?? true,
            isCollectPaymentStatus: true);
        break;
      case ContactActionItemType.paymentLink:
        widget.accountDetailsScreenActions?.paymentLinkButtonTapped(
            context: context,
            hpaNumber: hpaNumber ?? "",
            allocatedToCurrentUser: allocatedToCurrentUser ?? true,
            isSendPaymentLinkStatus: true);
        break;
      default:
        return null;
    }
    return null;
  }

  void _pennyDropPopup(BuildContext buildContext,
      {required AccountDetailsDataState accountState,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
      String? errorMessage}) {
    PennyDropNameMatchingType? nameMatchingType =
        nameMatchResponseEntity?.getPennyDropNameMatchCase();
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return NACHStatusDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid &&
                  nameMatchingType == PennyDropNameMatchingType.above80
              ? AppAsset.document_success
              : AppAsset.document_failed,
          title: (errorMessage?.isNotEmpty ?? false)
              ? errorMessage ?? ""
              : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getPennyDropTitle(
                      nameMatchingType, errorMessage ?? "", context)
                  : nameMatchResponseEntity?.errorMessage ?? "",
          beneficiaryName:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getPennyDropBeneficiaryName(
                      nameMatchingType, context, nameMatchResponseEntity)
                  : "",
          accountStatus:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                              "") ==
                          NACHConstants.kValid &&
                      nameMatchingType != PennyDropNameMatchingType.below60
                  ? context.allocatedAccountLocalization.active
                  : "",
          additionalText: accountState.tryAgainButtonCount ==
                  NACHConstants.kTryAgainCount
              ? context.allocatedAccountLocalization.pleaseTryAfterSomeTime
              : getAdditionalText(
                  nameMatchingType: nameMatchingType,
                  context: context,
                  pennyDropStatus: nameMatchResponseEntity?.statusAsPerSource
                          ?.toLowerCase() ??
                      ""),
          declarationText:
              (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") ==
                      NACHConstants.kValid
                  ? getDeclarationText(nameMatchingType, context)
                  : "",
          secondaryButtonTitle: getSecondaryButtonTitle(
              accountState: accountState,
              errorMessage: errorMessage,
              nameMatchResponseEntity: nameMatchResponseEntity,
              nameMatchingType: nameMatchingType,
              context: context),
          onSecondaryButtonClick: () {
            if (errorMessage?.isNotEmpty ?? false) {
              _showPleaseWaitDialog(
                  message: NACHConstants.kPleaseWait,
                  buildContext: buildContext);
              buildContext.read<AccountDetailsBloc>().add(PennyDropEvent(
                  paymentHistoryEntity:
                      accountState.accountDetailsEntity?.paymentHistoryEntity,
                  isTryAgain: true));
              Navigator.of(context).pop();
            } else if ((nameMatchResponseEntity?.statusAsPerSource
                            ?.toLowerCase() ??
                        "") !=
                    NACHConstants.kValid ||
                nameMatchingType == PennyDropNameMatchingType.below60) {
              Navigator.of(context).pop();
              _navigateSelectBankAccountScreen(
                  accountDetailsEntity: accountState.accountDetailsEntity);
            } else {
              Navigator.of(context).pop();
              collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
                  settings: RouteSettings(name: AppRouteNames.aCHMandateScreen),
                  builder: (context) {
                    return ACHMandateScreen(
                      listAddresses: accountState.accountDetailsEntity
                              ?.borrowerDetailsEntity?.contactAddress ??
                          [],
                      loanAccountNumber: widget.hpaNumber,
                      listContactNumber: accountState.accountDetailsEntity
                              ?.borrowerDetailsEntity?.contactNumbers ??
                          [],
                      installmentAmount: accountState.accountDetailsEntity
                              ?.loanDetailsEntity?.installmentAmount ??
                          0.0,
                      bankAccountNumber: accountState.accountDetailsEntity
                              ?.loanBankAccountEntity?.bankAccountNumber ??
                          "",
                    );
                  }));
            }
          },
          primaryButtonTitle: (errorMessage?.isNotEmpty ?? false) ||
                  nameMatchingType == PennyDropNameMatchingType.above80 ||
                  nameMatchingType == PennyDropNameMatchingType.below60 ||
                  (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                          "") !=
                      NACHConstants.kValid
              ? ""
              : context.allocatedAccountLocalization.changeAccount,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            _navigateSelectBankAccountScreen(
                accountDetailsEntity: accountState.accountDetailsEntity);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            accountState.tryAgainButtonCount = 0;
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _navigateSelectBankAccountScreen(
      {AccountDetailsEntity? accountDetailsEntity}) {
    widget.accountDetailsScreenActions?.navigateToSelectBankAccountScreen(
        installmentAmount:
            accountDetailsEntity?.loanDetailsEntity?.installmentAmount ?? 0.0,
        listContactNumber: widget.listContactNumber,
        listContactAddresses:
            accountDetailsEntity?.borrowerDetailsEntity?.contactAddress ?? [],
        borrowerCoBorrowersMap:
            _getBorrowAndCoBorrowDetails(accountDetailsEntity),
        hpaNumber: accountDetailsEntity?.paymentHistoryEntity?.hpaNo ?? "",
        isIndividual: _getIndividual(accountDetailsEntity));
  }

  void _showPleaseWaitDialog(
      {required String message, required BuildContext buildContext}) {
    showDialog(
      useRootNavigator: false,
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
        );
      },
      barrierDismissible: false,
    );
  }

  String getSecondaryButtonTitle(
      {required AccountDetailsDataState accountState,
      String? errorMessage,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity,
      PennyDropNameMatchingType? nameMatchingType,
      required BuildContext context}) {
    return accountState.tryAgainButtonCount == NACHConstants.kTryAgainCount
        ? ""
        : (errorMessage?.isNotEmpty ?? false)
            ? context.allocatedAccountLocalization.tryAgain
            : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                            "") ==
                        NACHConstants.kInValid ||
                    nameMatchingType == PennyDropNameMatchingType.below60
                ? context.allocatedAccountLocalization.changeAccount
                : (nameMatchResponseEntity?.statusAsPerSource?.toLowerCase() ??
                            "") ==
                        NACHConstants.kValid
                    ? context.allocatedAccountLocalization.proceed
                    : context.allocatedAccountLocalization.changeAccount;
  }

  String getPennyDropTitle(PennyDropNameMatchingType? nameMatchingType,
      String errorMessage, BuildContext context) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.above80:
        return context.allocatedAccountLocalization.pennyDropSuccess;
      case PennyDropNameMatchingType.between60To80:
      case PennyDropNameMatchingType.below60:
        return context.allocatedAccountLocalization.nameMismatchFound;
      default:
        return errorMessage;
    }
  }

  String getPennyDropBeneficiaryName(
      PennyDropNameMatchingType? nameMatchingType,
      BuildContext context,
      VerifyBankAccountStatusResponseEntity? nameMatchResponseEntity) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.above80:
      case PennyDropNameMatchingType.between60To80:
        return nameMatchResponseEntity?.accountName ?? "";
      default:
        return "";
    }
  }

  String getAdditionalText(
      {PennyDropNameMatchingType? nameMatchingType,
      required BuildContext context,
      required String pennyDropStatus}) {
    if (nameMatchingType == PennyDropNameMatchingType.below60 ||
        (pennyDropStatus.isNotEmpty &&
            pennyDropStatus != NACHConstants.kValid)) {
      return context.allocatedAccountLocalization.provideOtherBank;
    }
    return "";
  }

  String getDeclarationText(
      PennyDropNameMatchingType? nameMatchingType, BuildContext context) {
    switch (nameMatchingType) {
      case PennyDropNameMatchingType.between60To80:
        return context.allocatedAccountLocalization.pennyDropCheckBoxText;
      default:
        return "";
    }
  }

  @override
  void dispose() {
    debugPrint("timerService Account Detail $timerService");
    _scrollController.dispose();
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  void _openLinkedLoansPage(AccountDetailsEntity? accountDetailsEntity) {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
        builder: (context) {
          return LinkedLoanScreen(
              accountDetailsEntity:
                  accountDetailsEntity ?? AccountDetailsEntity());
        }));
  }

  bool _getIndividual(AccountDetailsEntity? accountDetailsEntity) {
    return accountDetailsEntity?.borrowerDetailsEntity?.isIndividual ?? false;
  }

  Map<String, String> _getBorrowAndCoBorrowDetails(
      AccountDetailsEntity? accountDetailsEntity) {
    int count = 0;
    Map<String, String> borrowerCoBorrowersMap = {};
    if (_getIndividual(accountDetailsEntity)) {
      borrowerCoBorrowersMap.putIfAbsent(NACHConstants.kBorrower,
          () => accountDetailsEntity?.borrowerDetailsEntity?.name() ?? "");
    } else {
      borrowerCoBorrowersMap.putIfAbsent(NACHConstants.kBorrower,
          () => accountDetailsEntity?.borrowerDetailsEntity?.entityName ?? "");
    }
    accountDetailsEntity?.coBorrowerEntity?.forEach((element) {
      count++;
      if (element.name().trim().isNotEmpty) {
        borrowerCoBorrowersMap.putIfAbsent(
            "${NACHConstants.kCoBorrower} $count", () => element.name());
      }
    });
    return borrowerCoBorrowersMap;
  }

  void _actionsOnNACHAlert(AccountDetailsEntity? accountDetailsEntity) {
    switch (
        accountDetailsEntity?.loanBankAccountEntity?.nachStatus ?? kInActive) {
      case kPending:
        _showSuccessPopUp(
            buildContext: context,
            loanBankAccountEntity:
                accountDetailsEntity?.loanBankAccountEntity ??
                    LoanBankAccountEntity(),
            statusTitle: context.allocatedAccountLocalization.eMandatePending,
            accountName:
                accountDetailsEntity?.loanBankAccountEntity?.accountHolderName,
            accountNumber:
                accountDetailsEntity?.loanBankAccountEntity?.bankAccountNumber,
            image: AppAsset.document_warning);
        break;
      case kDeclined:
        _showSuccessPopUp(
            buildContext: context,
            loanBankAccountEntity:
                accountDetailsEntity?.loanBankAccountEntity ??
                    LoanBankAccountEntity(),
            statusTitle: context.allocatedAccountLocalization.eMandateDeclined,
            accountName:
                accountDetailsEntity?.loanBankAccountEntity?.accountHolderName,
            accountNumber:
                accountDetailsEntity?.loanBankAccountEntity?.bankAccountNumber,
            image: AppAsset.document_failed);
        break;
      default:
        collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
            settings:
                RouteSettings(name: AppRouteNames.selectBankAccountScreen),
            builder: (context) {
              return SelectBankAccountScreen(
                installmentAmount: accountDetailsEntity
                        ?.loanDetailsEntity?.installmentAmount ??
                    0.0,
                listContactNumber: widget.listContactNumber,
                listContactAddresses: accountDetailsEntity
                        ?.borrowerDetailsEntity?.contactAddress ??
                    [],
                hpaNumber: accountDetailsEntity?.hpaNumber ?? "",
                borrowerCoBorrowersMap:
                    _getBorrowAndCoBorrowDetails(accountDetailsEntity),
                isIndividual: _getIndividual(accountDetailsEntity),
              );
            }));
        break;
    }
  }

  void _showSuccessPopUp(
      {required BuildContext buildContext,
      required LoanBankAccountEntity loanBankAccountEntity,
      String? statusTitle,
      String? accountNumber,
      String? accountName,
      AppAsset? image}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return NACHStatusDialogWidget(
          key: NachWidgetKeys.pennyDropDialogKey,
          image: image,
          title: statusTitle ?? "",
          beneficiaryName: accountName,
          accountNumber: accountNumber,
          isInfoIconVisible: true,
          additionalText:
              context.allocatedAccountLocalization.mandateSetUpOnTheSameAccount,
          secondaryButtonTitle: context.allocatedAccountLocalization.yesText,
          onSecondaryButtonClick: () {
            Navigator.of(context).pop();
            _showPleaseWaitDialog(
                message: NACHConstants.kPleaseWait, buildContext: buildContext);
            BlocProvider.of<AccountDetailsBloc>(buildContext).add(
                PennyDropEvent(
                    paymentHistoryEntity: PaymentHistoryEntity(
                        accountNumber: loanBankAccountEntity.bankAccountNumber,
                        accountHolderName:
                            loanBankAccountEntity.accountHolderName,
                        ifscCode: loanBankAccountEntity.ifscCode)));
          },
          primaryButtonTitle: context.allocatedAccountLocalization.noText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
