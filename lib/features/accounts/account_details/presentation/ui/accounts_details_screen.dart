import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:localization/localization.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../disposition/record_ptp/domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/presentation/ui/RaiseHelpDeskMenuItemAction.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../data/model/account_details_request_model.dart";
import "../../domain/entities/account_details_entity.dart";
import "../bloc/account_details_bloc.dart";
import "components/account_details_accordions_widget.dart";
import "components/customer_details_widget.dart";
import "components/wrong_single_contact_widget.dart";

class AccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> contactNumbers;
  final String customerEmail;

  const AccountDetailsScreen(
      {super.key,
      required this.hpaNumber,
      required this.contactNumbers,
      required this.customerEmail});

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   body: BlocProvider(
    //     create: (context) => AccountDetailsBloc(),
    //     child: AccountDetailsView(
    //       hpaNumber: hpaNumber,
    //       listContactNumber: contactNumbers,
    //     ),
    //   ),
    // );
    return BlocProvider(
      create: (context) => AccountDetailsBloc(),
      child: AccountDetailsView(
        hpaNumber: hpaNumber,
        listContactNumber: contactNumbers,
        customerEmail: customerEmail,
      ),
    );
  }
}

class AccountDetailsView extends StatefulWidget {
  final String hpaNumber;
  final List<ContactNumberEntity> listContactNumber;
  final String customerEmail;
  const AccountDetailsView(
      {Key? key,
      required this.hpaNumber,
      required this.listContactNumber,
      required this.customerEmail})
      : super(key: key);

  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
  bool showBackToTopButton = false;
  late ScrollController _scrollController;
  TimerService? timerService;

  @override
  void initState() {
    super.initState();

    //TODO CLUB both(GetInitialAccountDetailsEvent,GetAccountDetailsEvent) add event to single
    BlocProvider.of<AccountDetailsBloc>(context).add(
        GetInitialAccountDetailsEvent(
            listContactNumbers: widget.listContactNumber,
            customerEmail: widget.customerEmail));

    BlocProvider.of<AccountDetailsBloc>(context).add(GetAccountDetailsEvent(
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

// This function is triggered when the user presses the back-to-top button
  void scrollToTop() {
    _scrollController.animateTo(0,
        duration: Duration(milliseconds: 500), curve: Curves.linear);
  }

  void _navigateToRecordPTP(String hpaNumber) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc()
          ..add(GetAllocatedAccountEvent(hpaNumber: hpaNumber)),
        child: RecordPtpScreen(),
      );
    }));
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

  void _timerCallBack(String? callerId) {
    context
        .read<AccountDetailsBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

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
                      RaiseHelpDeskMenuItemAction().onHelpDeskKebabMenuTap(loggedInUserEmail);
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
                BlocConsumer<AccountDetailsBloc, AccountDetailsState>(
                  listener: (context, state) {
                    var msg = "";
                    if (state is AccountDetailsOnlineCallSuccessState) {
                      msg = context.allocatedAccountLocalization
                          .callSuccessfullyPlacedText;
                    } else if (state is AccountDetailsOnlineCallFailureState) {
                      msg = state.errorMessage; //"Failed to place call";
                    } else if (state is NoContactDetailFoundState) {
                      msg = state.errorMessage;
                    }
                    if (msg != "") {
                      var snackBar = SnackBar(content: Text(msg));
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    }
                    if (state is ShowBottomSheet) {
                      performActionOnClick(
                          state.actionType, context, widget.hpaNumber,
                          listContactNumberEntity:
                              state.listContactNumberEntity);
                    } else if (state is SelectedCustomerNumber) {
                      if (state.actionType == ContactActionItemType.call) {
                        context.read<AccountDetailsBloc>().add(
                            OnlineCallClickEvent(
                                customerNumber: state.customerNumber));
                      }
                    } else if (state is AccountDetailsViewState) {
                      if (state.status == AccountDetailStatus.callStarted) {
                        if (timerService == null) {
                          timerService = TimerService();
                        }
                        timerService?.startTimer(
                            () => _timerCallBack(state.callerId),
                            AllocatedAccountsConstants
                                .kFrequencyForPeriodicCall);
                        _showCallInProgress(context
                            .allocatedAccountLocalization.callInProgressText);
                      } else if (state.status ==
                          AccountDetailStatus.callInProgress) {
                        // if (timerService != null &&
                        //     !(timerService?.isActiveTimerStatus() ?? false)) {
                        //   timerService?.startTimer(() => _timerCallBack(state.callId),
                        //       AllocatedAccountsConstants.kFrequencyForPeriodicCall);
                        //   _showCallInProgress(context.allocatedAccountLocalization.callInProgressText);
                        // }
                      } else if (state.status ==
                          AccountDetailStatus.callCompleted) {
                        _stopTimer();
                        Navigator.pop(context);
                        _navigateToRecordPTP(state.hpaNumber ?? "");
                      } else if (state.status ==
                          AccountDetailStatus.callStatusFailure) {
                        _stopTimer();
                        Navigator.pop(context);
                        if (state.hasMultipleContactNumbers ?? false) {
                          _showContactListBottomSheet(
                              context, state.contactNumberListEntity);
                        } else {
                          _navigateToRecordPTP(state.hpaNumber ?? "");
                        }
                      }
                    } else if (state is AccountDetailsCompletedState) {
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
                      }
                    }
                  },
                  builder: (context, state) {
                    if (state is AccountDetailsCompletedState) {
                      return Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: Column(
                          children: [
                            CustomerDetailsWidget(
                              accountDetailsEntity: state.accountDetailsEntity,
                              hpaNumber: widget.hpaNumber,
                              onActionTap: (actionType) {
                                switch (actionType) {
                                  case ContactActionItemType.call:
                                    {
                                      context
                                          .read<AccountDetailsBloc>()
                                          .add(DecideOnlineCall(
                                            borrowerDetailsEntity: state
                                                .accountDetailsEntity
                                                .borrowerDetailsEntity,
                                            contactActionItemType: actionType,
                                          ));
                                      break;
                                    }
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
                                    performActionOnClick(
                                        actionType, context, widget.hpaNumber);
                                    break;
                                  case ContactActionItemType.collectPayment:
                                    performActionOnClick(
                                        actionType, context, widget.hpaNumber);
                                    break;
                                  case ContactActionItemType.paymentLink:
                                    performActionOnClick(
                                        actionType, context, widget.hpaNumber);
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
                              entity: state.accountDetailsEntity,
                            ),
                            const SizedBox(
                              height: Constants.kSize48,
                            ),
                          ],
                        ),
                      );
                    } else if (state is AccountDetailsLoadingState ||
                        state is AccountDetailsInitialState) {
                      return Positioned.fill(
                        child: Container(
                          height: double.infinity,
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      );
                    } else {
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
                    }
                  },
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

  RecordPtpHpaSearchEntity mapToHpaNumberEntity(
      AccountDetailsEntity accountDetailsEntity) {
    return RecordPtpHpaSearchEntity(
      hpaNumber: accountDetailsEntity.hpaNumber,
      overDueAmount:
          accountDetailsEntity.loanDetailsEntity?.totalOverdue.toString(),
      contactNumberEntity:
          accountDetailsEntity.borrowerDetailsEntity?.contactNumbers,
      contactAddressEntity:
          accountDetailsEntity.borrowerDetailsEntity?.contactAddress,
      lineOfBusiness: accountDetailsEntity.loanDetailsEntity?.lineOfBusiness,
      contractStatus: accountDetailsEntity.loanDetailsEntity?.contractStatus,
      repoStatus: accountDetailsEntity.loanDetailsEntity?.repoStatus,
      customerEmail: "",
      //TODO: Need to add here not coming from API
      customerName: accountDetailsEntity.borrowerDetailsEntity?.name(),
      clusterId: accountDetailsEntity.borrowerDetailsEntity?.clusterId,
      legalInitiated: "",
      chequeReturnCharges:
          accountDetailsEntity.loanDetailsEntity?.chequeReturnCharges,
      aic: accountDetailsEntity.loanDetailsEntity?.aic,
      legalCharges: accountDetailsEntity.loanDetailsEntity?.legalCharges,
      vehicleReleaseCharges:
          accountDetailsEntity.loanDetailsEntity?.vehicleReleaseCharges,
      cashHandlingCharges:
          accountDetailsEntity.loanDetailsEntity?.cashHandlingCharges,
      currentDemand: accountDetailsEntity.loanDetailsEntity?.currentDemand,
      overdueDemand: accountDetailsEntity.loanDetailsEntity?.overdueDemand,
      accountType: accountDetailsEntity.accountType,
    );
  }

  Future<dynamic>? showWrongContact(
      BuildContext buildContext, String contactNumber) {
    return showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: context,
      builder: (context) {
        return WrongSingleContactWidget(
          contactNumber: contactNumber,
          onCallTapped: (contactNumber) {
            buildContext
                .read<AccountDetailsBloc>()
                .add(OnlineCallClickEvent(customerNumber: contactNumber));
          },
        );
      },
    );
  }

  void _showContactListBottomSheet(BuildContext buildContext,
      List<ContactNumberEntity>? contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            buildContext
                .read<AccountDetailsBloc>()
                .add(OnlineCallClickEvent(customerNumber: selectContact));
          },
        );
      },
    );
  }

  Future<dynamic>? performActionOnClick(ContactActionItemType? actionItemType,
      BuildContext buildContext, String? hpaNumber,
      {List<ContactNumberEntity>? listContactNumberEntity}) {
    switch (actionItemType) {
      case ContactActionItemType.sms:
      case ContactActionItemType.whatsApp:
      case ContactActionItemType.call:
        _showContactListBottomSheet(buildContext, listContactNumberEntity);
        break;
      case ContactActionItemType.recordPTPMOM:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc()
              ..add(GetAllocatedAccountEvent(hpaNumber: hpaNumber)),
            child: RecordPtpScreen(),
          );
        })).then((value) {
          context.read<AccountDetailsBloc>().add(GetAccountDetailsEvent(
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: hpaNumber ?? "")));
        });
        break;
      case ContactActionItemType.collectPayment:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc()
              ..add(GetAllocatedAccountEvent(
                  isCollectPaymentStatus: true, hpaNumber: hpaNumber)),
            child: RecordPtpScreen(),
          );
        }));
      case ContactActionItemType.paymentLink:
        return collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc()
              ..add(GetAllocatedAccountEvent(
                  isSendPaymentLinkStatus: true, hpaNumber: hpaNumber)),
            child: RecordPtpScreen(),
          );
        }));
      default:
        return null;
    }
    return null;
  }

  @override
  void dispose() {
    //_stopTimer();
    debugPrint("timerService Account Detail $timerService");
    _scrollController.dispose();
    super.dispose();
  }

  void _stopTimer() {
    //TODO: Check how to cancel timer
    // if (timerService != null) {
    timerService?.cancelTimer();
    // }
  }
}
