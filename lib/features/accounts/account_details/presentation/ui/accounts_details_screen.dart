import "dart:io" show Platform;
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
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:localization/localization.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../data/model/account_details_request_model.dart";
import "../../domain/entities/payment_history_entity.dart";
import "../bloc/account_details_bloc.dart";
import "components/DeviceListWidget.dart";
import "components/account_details_accordions_widget.dart";
import "components/customer_details_widget.dart";

class AccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> contactNumbers;
  final String? userName;
  final String customerEmail;

  const AccountDetailsScreen(
      {super.key,
      required this.hpaNumber,
      required this.contactNumbers,
      this.userName,
      required this.customerEmail});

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
      ),
    );
  }
}

class AccountDetailsView extends StatefulWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> listContactNumber;
  final String? userName;
  final String customerEmail;
  const AccountDetailsView(
      {Key? key,
      required this.hpaNumber,
      required this.listContactNumber,
      this.userName,
      required this.customerEmail})
      : super(key: key);

  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
  bool showBackToTopButton = false;
  late ScrollController _scrollController;
  TimerService? timerService;
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin;
  List<BluetoothDevice> deviceList = [];
  Future<void> startScanning() async {
    await FlutterBluePlus.bondedDevices.then((value) {
      for (var element in value) {
        setState(() {
          if (element.name.startsWith(kVisiontekPrefix) ||
              element.name.startsWith(kEvolutePrefix)) {
            deviceList.add(element);
          }
        });
      }
    });
  }

  String printerName = "";
  @override
  void initState() {
    super.initState();
    activateBluetooth();
    BlocProvider.of<AccountDetailsBloc>(context).add(GetAccountDetailsEvent(
        listContactNumbers: widget.listContactNumber,
        customerEmail: widget.customerEmail,
        accountDetailsRequestModel:
            AccountDetailsRequestModel(hpaNumber: widget.hpaNumber)));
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

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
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
      backgroundColor: context.getColor(AppColor.primary_background_white),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: showBackToTopButton
          ? Container(
              margin: EdgeInsets.only(right: Constants.kSize8),
              child: FloatingActionButton(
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
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.raiseATicketText,
                context.allocatedAccountLocalization.addContactNumberText,
                context.allocatedAccountLocalization.addAddressText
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
                      }
                    }),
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
                          _navigateToRecordPTP(state.hpaNumber ?? "");
                        } else if (state.status ==
                            CloudTelephonyStateStatus.callStatusFailure) {
                          _stopTimer();
                          Navigator.pop(context);
                          if (state.hasMultipleContactNumbers ?? false) {
                            showContactListBottomSheet(
                                context, state.contactNumberListEntity);
                          } else {
                            _navigateToRecordPTP(state.hpaNumber ?? "");
                          }
                        }
                      },
                    ),
                  ],
                  child:
                      BlocBuilder<AccountDetailsBloc, AccountDetailsDataState>(
                    buildWhen: (preState, currentState) {
                      return !(currentState.status != null &&
                          (currentState.status ==
                                  AccountDetailStatus.resendReceiptLoading ||
                              currentState.status ==
                                  AccountDetailStatus.resendReceiptSuccess ||
                              currentState.status ==
                                  AccountDetailStatus.resendReceiptFailure ||
                              currentState.status ==
                                  AccountDetailStatus.printReceiptLoading ||
                              currentState.status ==
                                  AccountDetailStatus.printReceiptSuccess));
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
                              context.collectionCommonLocalization.failureText,
                              style: TextStyle(
                                  color: context.getColor(
                                    AppColor.primary_disabled_grey,
                                  ),
                                  fontSize: Constants.kSize16),
                            ),
                          ),
                        );
                      } else if (state.status ==
                          AccountDetailStatus.accountDetailsSuccess) {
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
                                      break;
                                    case ContactActionItemType.whatsApp:
                                      // TODO: Handle this case.
                                      break;
                                    case ContactActionItemType.sms:
                                      // TODO: Handle this case.
                                      break;
                                    case ContactActionItemType.location:
                                      // TODO: Handle this case.
                                      break;
                                    case ContactActionItemType.viewStatCard:
                                      // TODO: Handle this case.
                                      break;
                                    case ContactActionItemType.recordPTPMOM:
                                      performActionOnClick(actionType, context,
                                          widget.hpaNumber);
                                      break;
                                    case ContactActionItemType.collectPayment:
                                      performActionOnClick(actionType, context,
                                          widget.hpaNumber);
                                      break;
                                    case ContactActionItemType.paymentLink:
                                      performActionOnClick(actionType, context,
                                          widget.hpaNumber);
                                      break;
                                    default:
                                      break;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: Constants.kPadding24,
                              ),
                              AccountDetailsAccordionsWidget(
                                entity: state.accountDetailsEntity!,
                                printData: (itemEntity, historyEntity) async {
                                  if (deviceList.isNotEmpty) {
                                    if (deviceList.length == 1) {
                                      BlocProvider.of<AccountDetailsBloc>(
                                              context)
                                          .add(PrintDataEvent(
                                              printerName:
                                                  deviceList.first.name,
                                              printerId: deviceList.first.id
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
                                                          element.name
                                                              .contains(value))
                                                      .name,
                                                  printerId: deviceList
                                                      .firstWhere((element) =>
                                                          element.name
                                                              .contains(value))
                                                      .id
                                                      .toString(),
                                                  historyEntity: historyEntity,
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

  Future<dynamic>? performActionOnClick(ContactActionItemType? actionItemType,
      BuildContext buildContext, String? hpaNumber,
      {List<ContactNumberEntity>? listContactNumberEntity}) {
    switch (actionItemType) {
      case ContactActionItemType.sms:
      case ContactActionItemType.whatsApp:
      case ContactActionItemType.call:
        break;
      case ContactActionItemType.recordPTPMOM:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return RecordPtpPage(hpaNumber: hpaNumber ?? "");
        })).then((value) {
          context.read<AccountDetailsBloc>().add(GetAccountDetailsEvent(
              listContactNumbers: widget.listContactNumber,
              customerEmail: widget.customerEmail,
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: hpaNumber ?? "")));
        });
      case ContactActionItemType.collectPayment:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return RecordPtpPage(
            hpaNumber: hpaNumber ?? "",
            isCollectPaymentStatus: true,
          );
        }));
      case ContactActionItemType.paymentLink:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return RecordPtpPage(
            hpaNumber: hpaNumber ?? "",
            isSendPaymentLinkStatus: true,
          );
        }));
      default:
        return null;
    }
    return null;
  }

  @override
  void dispose() {
    debugPrint("timerService Account Detail $timerService");
    _scrollController.dispose();
    FlutterBluePlus.stopScan();
    super.dispose();
  }
}
