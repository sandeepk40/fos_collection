import "package:database/user/user_account_database_connector_impl.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/user/data/datasource/remote/user_info_api.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
// import "../../../../common/user/data/models/user_lmsfinnoneaccess_reponse_model.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../common/add_address/presentation/ui/add_address_screen.dart";
import "../../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../disposition_widget_keys.dart";
import "../../utils/disposition_utils.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../history/presentation/bloc/disposition_history_bloc.dart";
import "../../../history/presentation/ui/disposition_history_screen.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../bloc/record_ptp_bloc.dart";
import "components/mode_of_contact_widget.dart";
import "components/record_mom_all_linked_loan_bottom_sheet.dart";
import "components/record_ptp_mom_field_widget.dart";
import "record_ptp_screen_actions.dart";

class RecordPtpPage extends StatelessWidget {
  const RecordPtpPage(
      {super.key,
      this.hpaNumber = "",
      this.isSendPaymentLinkStatus,
      this.isCollectPaymentStatus,
      this.isAllocatedUser = true});

  final String hpaNumber;
  final bool? isSendPaymentLinkStatus;
  final bool? isCollectPaymentStatus;
  final bool isAllocatedUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => RecordPtpBloc(),
        child: RecordPtpView(
          hpaNumber: hpaNumber,
          isSendPaymentLinkStatus: isSendPaymentLinkStatus,
          isCollectPaymentStatus: isCollectPaymentStatus,
          isAllocatedUser: isAllocatedUser,
          recordPtpScreenActions: RecordPtpScreenActions(),
        ),
      ),
    );
  }
}

class RecordPtpView extends StatefulWidget {
  RecordPtpView(
      {super.key,
      this.hpaNumber = "",
      this.isSendPaymentLinkStatus,
      this.isCollectPaymentStatus,
      this.isAllocatedUser = true,
      this.recordPtpScreenActions});

  final String hpaNumber;
  final bool? isSendPaymentLinkStatus;
  final bool? isCollectPaymentStatus;
  final bool isAllocatedUser;
  final RecordPtpScreenActions? recordPtpScreenActions;

  @override
  State<RecordPtpView> createState() => _RecordPtpViewState();
}

class _RecordPtpViewState extends State<RecordPtpView> {
  void _showUserAccessDialog({required String userMessage}) {
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return CustomDialogBoxWidget(
            title: userMessage,
            image: AppAsset.lead_warning,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.of(context).pop();
            },
          );
        });
  }

  String getUserMessage(bool isLmsActive, bool isFinnoneActive) {
    if (isLmsActive == false && isFinnoneActive == false) {
      return kUserNotInLmsFinnone;
    } else if (isLmsActive == false) {
      return kUserNotInLms;
    } else if (isFinnoneActive == false) {
      return kUserNotInFinnone;
    }
    return "";
  }

  @override
  void initState() {
    super.initState();
    context.read<RecordPtpBloc>().add(GetAllocatedAccountEvent(
        hpaNumber: widget.hpaNumber,
        isCollectPaymentStatus: widget.isCollectPaymentStatus,
        isSendPaymentLinkStatus: widget.isSendPaymentLinkStatus,
        isAllocatedUser: widget.isAllocatedUser));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: RecordPTPWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.recordPTPOrMOMText,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: RecordPTPWidgetKeys.backButton,
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            var state = context.read<RecordPtpBloc>().state;
            if ((state.recordPtpEntity?.selectModeOfContact ?? "").isNotEmpty) {
              _onBackButtonPopup();
            } else {
              if (collectionGlobalNavigatorKey.currentState!.canPop()) {
                collectionGlobalNavigatorKey.currentState?.pop();
              }
            }
          },
        ),
        trailingIcons: <Widget>[
          FutureBuilder<bool>(
            future: CommonUtils.getNetworkStatus(),
            builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
              return BlocBuilder<RecordPtpBloc, RecordPtpDataState>(
                builder: (context, state) {
                  return kebabMenuButton(
                      key: GlobalKey(),
                      menuOptions: [
                        MenuOptionModel(
                            menuType: MenuOptions.viewPtpMomHistory,
                            isEnabled: snapshot.data ?? false,
                            index: 0),
                        MenuOptionModel(
                            menuType: MenuOptions.addContactNumber,
                            isEnabled: (state.isAddNumber ?? false) &&
                                (snapshot.data ?? false),
                            index: 1),
                        MenuOptionModel(
                            menuType: MenuOptions.addAddress,
                            isEnabled: (state.isAddAddress ?? false) &&
                                (snapshot.data ?? false),
                            index: 2),
                        MenuOptionModel(
                            menuType: MenuOptions.helpDesk,
                            isEnabled: true,
                            index: 3),
                      ],
                      popList: [],
                      onItemSelected: (onItemSelected) {
                        switch (onItemSelected) {
                          case 0:
                            {
                              collectionGlobalNavigatorKey.currentState?.push(
                                  MaterialPageRoute(
                                      settings: RouteSettings(
                                          name: AppRouteNames
                                              .dispositionHistoryScreen),
                                      builder: (buildContext) {
                                        return BlocProvider(
                                          create: (buildContext) =>
                                              DispositionHistoryBloc()
                                                ..add(IntialDataEvent(
                                                    hpaNumber: context
                                                            .read<
                                                                RecordPtpBloc>()
                                                            .recordPtpMomEntity
                                                            .allocatedAccountEntity
                                                            ?.loanAccountNumber ??
                                                        "")),
                                          child: DispositionHistoryScreen(),
                                        );
                                      }));
                              break;
                            }
                          case 1:
                            {
                              collectionGlobalNavigatorKey.currentState
                                  ?.push(MaterialPageRoute(
                                      settings: RouteSettings(
                                          name: AppRouteNames.addContactScreen),
                                      builder: (context) {
                                        return AddContactScreen(
                                            primaryAddressEntity: CommonUtils
                                                .getPrimaryAddress(state
                                                        .recordPtpEntity
                                                        ?.allocatedAccountEntity
                                                        ?.addressEntity ??
                                                    []),
                                            hpaNumber: state
                                                    .recordPtpEntity
                                                    ?.allocatedAccountEntity
                                                    ?.loanAccountNumber ??
                                                "",
                                            contactNumberList: state
                                                    .recordPtpEntity
                                                    ?.allocatedAccountEntity
                                                    ?.contactNumberList ??
                                                []);
                                      }))
                                  .then((isContactAdded) {
                                if (isContactAdded != null) {
                                  context.read<RecordPtpBloc>().add(
                                      UpdateAddContactAddressEvent(
                                          isAllocatedUser:
                                              widget.isAllocatedUser));
                                }
                              });
                            }
                            break;
                          case 2:
                            collectionGlobalNavigatorKey.currentState
                                ?.push(MaterialPageRoute(
                                    settings: RouteSettings(
                                        name: AppRouteNames.addAddressScreen),
                                    builder: (buildContext) {
                                      return AddAddressScreen(
                                        addressType:
                                            CommonUtils.getAddressTypeNotAdded(
                                                state
                                                        .recordPtpEntity
                                                        ?.allocatedAccountEntity
                                                        ?.addressEntity ??
                                                    []),
                                        phoneNumber:
                                            CommonUtils.getPrimaryContactNumber(
                                                state
                                                        .recordPtpEntity
                                                        ?.allocatedAccountEntity
                                                        ?.contactNumberList ??
                                                    []),
                                        hpaNumber: widget.hpaNumber,
                                        clusterId: state
                                                .recordPtpEntity
                                                ?.allocatedAccountEntity
                                                ?.clusterId ??
                                            "",
                                        email: state
                                                .recordPtpEntity
                                                ?.allocatedAccountEntity
                                                ?.customerEmail ??
                                            "",
                                      );
                                    }))
                                .then((addAdressEntity) {
                              if (addAdressEntity != null) {
                                context.read<RecordPtpBloc>().add(
                                    UpdateAddContactAddressEvent(
                                        isAllocatedUser:
                                            widget.isAllocatedUser));
                              }
                            });
                            break;
                          case 3:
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
                      });
                },
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<RecordPtpBloc, RecordPtpDataState>(
        listener: (context, state) {
          if (state.recordPtpMomAlert != null) {
            _recordDialogPopup(state.recordPtpMomAlert!);
          }
          if ((state.isLmsActive == false || state.isFinnoneActive == false) &&
              state.showAcessPopup == true) {
            _showUserAccessDialog(userMessage: state.userAccessMessage ?? "");
          }
          if (state.showMessage != null) {
            CommonUtils.showSnackBar(state.showMessage.toString(), context);
          }
          if (state.collectPaymentScreenNavigation == true) {
            widget.recordPtpScreenActions?.collectPaymentNavigation(context);
          }
          if (state.restriction != null && state.restriction!.isNotEmpty) {
            List<RestrictionType> restriction = state.restriction!;
            UserRestrictionsDialogHelper.showPopUp(
                buildContext: context, restrictionType: restriction.first);
          }
          if (state.isUnDepositedPayments == true &&
              state.unDepositedPaymentsErrMsg != null &&
              state.unDepositedPaymentsErrMsg!.isNotEmpty) {
            showDialog(
              context: collectionGlobalNavigatorKey.currentContext!,
              builder: (context) {
                if (state.recordPtpEntity?.isOffline ?? false) {
                  return CustomDialogBoxWidget(
                    title: context.dispositionAndDepositionLocalization
                        .pleaseComeOnlineMsg,
                    primaryButtonTitle:
                        context.dispositionAndDepositionLocalization.okText,
                    image: AppAsset.document_failed,
                    isCloseButtonVisible: true,
                    onCloseButtonClick: () {
                      Navigator.pop(context);
                    },
                    onPrimaryButtonClick: () {
                      Navigator.pop(context);
                    },
                    subTitle: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                          text: state.unDepositedPaymentsErrMsg,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  fontSize: Constants.kSize14,
                                  color: context
                                      .getColor(AppColor.primary_black))),
                    ),
                  );
                }
                return CustomDialogBoxWidget(
                  title: context.dispositionAndDepositionLocalization
                      .pleaseCompleteDepositionToProceedText,
                  primaryButtonTitle: context
                      .dispositionAndDepositionLocalization.depositNowText,
                  image: AppAsset.document_failed,
                  isCloseButtonVisible: true,
                  onCloseButtonClick: () {
                    Navigator.pop(context);
                  },
                  onPrimaryButtonClick: () {
                    Navigator.pop(context);
                    _navigateToDeposition();
                  },
                  subTitle: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        text: state.unDepositedPaymentsErrMsg,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: Constants.kSize14,
                            color: context.getColor(AppColor.primary_black))),
                  ),
                );
              },
            );
          }
          if (state.ptpMomState == RecordPtpStateStatus.showBottomSheet) {
            _showBottomSheet(context, state);
          }
        },
        builder: (context, state) {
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
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                blurRadius: 10.0,
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Wrap(children: [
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
                                if (state.recordPtpEntity
                                        ?.allocatedAccountEntity !=
                                    null) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: Constants.kPadding20),
                                    child: ModeOfContactWidget(
                                      key: RecordPTPWidgetKeys
                                          .modeOfContactWidgetKey,
                                      isEnabled: state.recordPtpEntity
                                          ?.isModeOfContactEnable,
                                      title: context
                                          .dispositionAndDepositionLocalization
                                          .modeOfContactText,
                                      isMandatory: true,
                                      titleTextStyle: AppFonts.georamaRegular14,
                                      radioOptions:
                                          state.recordPtpEntity?.modeOfContact,
                                      selectedOption: state
                                          .recordPtpEntity?.selectModeOfContact,
                                      onSelected: (selectedValue) {
                                        context
                                            .read<RecordPtpBloc>()
                                            .add(RecordPtpFieldChangeEvent(
                                              selectField: RecordPtpFieldSelect
                                                  .modeOfContact,
                                              selectModeOfContact:
                                                  selectedValue,
                                            ));
                                      },
                                    ),
                                  ),
                                ],
                                if (state.recordPtpEntity
                                            ?.selectModeOfContact !=
                                        null &&
                                    (state.recordPtpEntity
                                                ?.selectModeOfContact ??
                                            "")
                                        .isNotEmpty) ...[
                                  RecordPtpMomFieldWidget(
                                    key: ValueKey("k_RecordPtpMomFields"),
                                    state: state,
                                    isAllocatedUser: widget.isAllocatedUser,
                                    onAddNumber: () {
                                      collectionGlobalNavigatorKey.currentState
                                          ?.push(MaterialPageRoute(
                                              settings: RouteSettings(
                                                  name: AppRouteNames
                                                      .addContactScreen),
                                              builder: (context) {
                                                return AddContactScreen(
                                                  primaryAddressEntity: CommonUtils
                                                      .getPrimaryAddress(state
                                                              .recordPtpEntity
                                                              ?.allocatedAccountEntity
                                                              ?.addressEntity ??
                                                          []),
                                                  hpaNumber: state
                                                          .recordPtpEntity
                                                          ?.allocatedAccountEntity
                                                          ?.loanAccountNumber ??
                                                      "",
                                                  contactNumberList: state
                                                          .recordPtpEntity
                                                          ?.allocatedAccountEntity
                                                          ?.contactNumberList ??
                                                      [],
                                                );
                                              }))
                                          .then((isContactAdded) {
                                        if (isContactAdded != null) {
                                          context.read<RecordPtpBloc>().add(
                                              UpdateAddContactAddressEvent(
                                                  isAllocatedUser:
                                                      widget.isAllocatedUser));
                                        }
                                      });
                                    },
                                  ),
                                ],
                              ]),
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
                      child: BlocBuilder<RecordPtpBloc, RecordPtpDataState>(
                        builder: (context, state) {
                          bool? isShowSubmit =
                              state.recordPtpEntity?.isSubmitEnable == true
                                  ? state.recordPtpEntity?.isSubmitEnable
                                  : state.submitButtonEnable;
                          String? hpaNo = state.recordPtpEntity
                              ?.allocatedAccountEntity?.loanAccountNumber;
                          String? buttonTitle =
                              DispositionUtils.getRecordPTPButtonTitle(state
                                      .recordPtpEntity
                                      ?.selectDispositionEntity
                                      ?.name ??
                                  "");
                          String? disposition = state.recordPtpEntity
                                  ?.selectDispositionEntity?.name ??
                              "";
                          RecordPtpEntity? recordPtpEntity =
                              context.read<RecordPtpBloc>().recordPtpMomEntity;
                          return FilledButtonWidget(
                            onButtonPress: isShowSubmit == true
                                ? () async {
                                    switch (buttonTitle) {
                                      case kViewSOA:
                                        widget.recordPtpScreenActions
                                            ?.viewSOANavigation(
                                                context: context,
                                                contractType: state
                                                        .recordPtpEntity
                                                        ?.allocatedAccountEntity
                                                        ?.accountType ??
                                                    "",
                                                hpaNumber: hpaNo ?? "",
                                                userID: state.recordPtpEntity
                                                        ?.userId ??
                                                    "");
                                        break;
                                      case kProceed:
                                        if (disposition == kSendPaymentLink) {
                                          if (state.isFinnoneActive == false) {
                                            _showUserAccessDialog(
                                                userMessage: getUserMessage(
                                                    state.isLmsActive!,
                                                    state.isFinnoneActive!));
                                            break;
                                          }
                                          widget.recordPtpScreenActions
                                              ?.paymentLinkANavigation(
                                                  recordPtpEntity);
                                        } else if (disposition ==
                                            kCollectPayment) {
                                          if (state.isLmsActive == true &&
                                              state.isFinnoneActive == true) {
                                            context.read<RecordPtpBloc>().add(
                                                RecordPtpCollectPaymentProceedEvent());
                                          } else {
                                            _showUserAccessDialog(
                                                userMessage: getUserMessage(
                                                    state.isLmsActive!,
                                                    state.isFinnoneActive!));
                                          }
                                        }
                                        break;
                                      default:
                                        if (state.isFinnoneActive == false) {
                                          _showUserAccessDialog(
                                              userMessage: getUserMessage(
                                                  state.isLmsActive!,
                                                  state.isFinnoneActive!));
                                          break;
                                        }
                                        context.read<RecordPtpBloc>().add(
                                            RecordPtpFieldSubmitEvent(
                                                hpaNumber: hpaNo ?? ""));
                                        break;
                                    }
                                  }
                                : null,
                            title: buttonTitle,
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

  void _showBottomSheet(BuildContext context, RecordPtpDataState state) {
    showModalBottomSheet(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Constants.kPadding16),
              topRight: Radius.circular(Constants.kPadding16)),
        ),
        context: context,
        builder: (ctx) {
          return RecordMomAllLinkedLoanBottomSheet(
              onConfirmButtonTap: () {
                context.read<RecordPtpBloc>().add(RecordPtpFieldConfirmEvent());
                Navigator.of(context).pop();
              },
              onSkipButtonTap: () {
                context.read<RecordPtpBloc>().add(RecordPtpFieldSkipEvent());
                Navigator.of(context).pop();
              },
              linkedLoanCount: state.recordPtpEntity?.linkedLoanCount,
              isSuperVisor: state.recordPtpEntity?.isSupervisor ?? false);
        });
  }

  void _recordDialogPopup(RecordPtpAlert alert) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: RecordPTPWidgetKeys.popUpWidgetKey,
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
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            if (alert.isPopToPrevious) {
              collectionGlobalNavigatorKey.currentState?.pop();
            }
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            if (alert.isPopToPrevious) {
              collectionGlobalNavigatorKey.currentState?.pop();
            }
          },
        );
      },
      barrierDismissible: false,
    );
  }

  void _onBackButtonPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.dispositionAndDepositionLocalization
                    .youHaveUnsavedInformationText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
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

  void _navigateToDeposition() {
    collectionGlobalNavigatorKey.currentState
        ?.popUntil((route) => route.isFirst);
    if (homeNavigatorKey.currentContext != null) {
      homeNavigatorKey.currentContext
          ?.read<CollectionDashboardBloc>()
          .add(TabChangeEvent(tabIndex: 3));
    } else if (dispositionNavigatorKey.currentContext != null) {
      dispositionNavigatorKey.currentContext
          ?.read<CollectionDashboardBloc>()
          .add(TabChangeEvent(tabIndex: 3));
    } else if (paymentNavigatorKey.currentContext != null) {
      paymentNavigatorKey.currentContext
          ?.read<CollectionDashboardBloc>()
          .add(TabChangeEvent(tabIndex: 3));
    }
  }
}
