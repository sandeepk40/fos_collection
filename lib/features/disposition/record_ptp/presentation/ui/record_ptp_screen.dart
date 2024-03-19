import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/foundation.dart";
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
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/record_ptp/utils/disposition_utils.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";
import "../../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../../payment/presentation/bloc/collect_payment_bloc.dart";
import "../../../../payment/presentation/ui/collect_payment_screen.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../history/presentation/bloc/disposition_history_bloc.dart";
import "../../../history/presentation/ui/disposition_history_screen.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_enums.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/record_ptp_bloc.dart";
import "components/mode_of_contact_widget.dart";
import "components/record_ptp_mom_field_widget.dart";
import "package:localization/localization.dart";
import "payment_link_screen.dart";
import "view_soa_screen.dart";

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
      this.isAllocatedUser = true});

  final String hpaNumber;
  final bool? isSendPaymentLinkStatus;
  final bool? isCollectPaymentStatus;
  final bool isAllocatedUser;

  @override
  State<RecordPtpView> createState() => _RecordPtpViewState();
}

class _RecordPtpViewState extends State<RecordPtpView> {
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
              return kebabMenuButton(
                  key: GlobalKey(),
                  menuOptions: [
                    MenuOptionModel(
                        menuType: MenuOptions.viewPtpMomHistory,
                        isEnabled: snapshot.data ?? false,
                        index: 0),
                    MenuOptionModel(
                        menuType: MenuOptions.addContactNumber,
                        isEnabled: snapshot.data ?? false,
                        index: 1),
                    MenuOptionModel(
                        menuType: MenuOptions.addAddress,
                        isEnabled: snapshot.data ?? false,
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
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (buildContext) {
                            return BlocProvider(
                              create: (buildContext) => DispositionHistoryBloc()
                                ..add(IntialDataEvent(
                                    hpaNumber: context
                                            .read<RecordPtpBloc>()
                                            .recordPtpMomEntity
                                            .allocatedAccountEntity
                                            ?.loanAccountNumber ??
                                        "")),
                              child: DispositionHistoryScreen(),
                            );
                          }));
                          break;
                        }
                      case 3:
                        {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (context) {
                            return RaiseATicketScreen();
                          }));
                        }
                        break;
                    }
                  });
            },
          ),
        ],
      ),
      body: BlocConsumer<RecordPtpBloc, RecordPtpDataState>(
        listener: (context, state) {
          if (state.recordPtpMomAlert != null) {
            _recordDialogPopup(state.recordPtpMomAlert!);
          }
          if (state.showMessage != null) {
            CommonUtils.showSnackBar(state.showMessage.toString(), context);
          }
          if (state.collectPaymentScreenNavigation == true) {
            RecordPtpEntity? recordPtpEntity =
                context.read<RecordPtpBloc>().recordPtpMomEntity;
            collectionGlobalNavigatorKey.currentState?.push(
              MaterialPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => CollectPaymentBloc()
                    ..add(InitialCollectPaymentEvent(
                        recordPtpEntity: recordPtpEntity)),
                  child: CollectPaymentScreen(),
                ),
              ),
            );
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
              barrierDismissible: true,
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
                              state.recordPtpEntity?.isSubmitEnable;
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
                          String? contactNo;
                          if (state.recordPtpEntity?.allocatedAccountEntity
                                  ?.contactNumberList?.isNotEmpty ??
                              false) {
                            ContactNumberEntity? contactNumberEntity = state
                                .recordPtpEntity
                                ?.allocatedAccountEntity
                                ?.contactNumberList
                                ?.firstWhere((element) =>
                                    element.type == kPrimaryNumber);
                            contactNo = contactNumberEntity?.phoneNumber;
                          }
                          return FilledButtonWidget(
                            onButtonPress: isShowSubmit == true
                                ? () async {
                                    switch (buttonTitle) {
                                      case kViewSOA:
                                        collectionGlobalNavigatorKey
                                            .currentState
                                            ?.push(
                                          MaterialPageRoute(
                                            builder: (buildContext) {
                                              return MultiBlocProvider(
                                                providers: [
                                                  BlocProvider.value(
                                                      value: BlocProvider.of<
                                                              RecordPtpBloc>(
                                                          context)),
                                                  BlocProvider<SOABloc>(
                                                    create: (BuildContext
                                                            context) =>
                                                        SOABloc(),
                                                  ),
                                                ],
                                                child: ViewSOAScreen(
                                                    contractNo: hpaNo,
                                                    empCode: state
                                                        .recordPtpEntity
                                                        ?.userId),
                                              );
                                            },
                                          ),
                                        );
                                        break;
                                      case kProceed:
                                        if (disposition == kSendPaymentLink) {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  BlocProvider(
                                                create: (context) =>
                                                    PaymentLinkBloc()
                                                      ..add(InitialPaymentLinkEvent(
                                                          recordPtpEntity:
                                                              recordPtpEntity)),
                                                child: PaymentLinkScreen(),
                                              ),
                                            ),
                                          );
                                        } else if (disposition ==
                                            kCollectPayment) {
                                          context.read<RecordPtpBloc>().add(
                                              RecordPtpCollectPaymentProceedEvent());
                                        }
                                        break;
                                      default:
                                        context
                                            .read<RecordPtpBloc>()
                                            .add(RecordPtpFieldSubmitEvent());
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
