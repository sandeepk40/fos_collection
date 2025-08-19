import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "package:url_launcher/url_launcher_string.dart";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/collection_business_route/page_route_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../accounts/linked_loan/domain/entities/linked_loan_entity.dart";
import "../../../assigned_task/presentation/ui/assigned_task_screen.dart";
import "../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../widgets/offline_widget.dart";
import "../../domain/entities/notification_entity.dart";
import "../bloc/notification_bloc.dart";
import "component/un_read_notification_widget.dart";
import "notification_listing_screen_actions.dart";

class NotificationListingScreen extends StatelessWidget {
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  final NotificationListingScreenActions? notificationListingScreenActions;

  NotificationListingScreen(
      {super.key,
      this.routeBack,
      NotificationListingScreenActions? notificationListingScreenActions})
      : notificationListingScreenActions = notificationListingScreenActions ??
            NotificationListingScreenActions();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationBloc()..add(GetInitialValues()),
      child: NotificationListingScreenView(
        routeBack: routeBack,
        notificationListingScreenActions: notificationListingScreenActions,
      ),
    );
  }
}

class NotificationListingScreenView extends StatefulWidget {
  final NotificationListingScreenActions? notificationListingScreenActions;
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  const NotificationListingScreenView(
      {Key? key, this.notificationListingScreenActions, this.routeBack});

  @override
  State<NotificationListingScreenView> createState() =>
      NotificationListingScreenViewState();
}

class NotificationListingScreenViewState
    extends State<NotificationListingScreenView> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.collectionCommonLocalization.notificationText,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[],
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
        child: BlocConsumer<NotificationBloc, NotificationState>(
            listener: (context, state) async {
          if (state.networkStatus ?? false) {
            if (state.redirectToLinkedLoan ?? false) {
              switch (state.selectedNotification?.notificationType ?? "") {
                case kDispositionLinkedLoanNotificationType:
                  widget.notificationListingScreenActions
                      ?.navigateToLinkedLoanScreen(
                          accountDetailsEntity: state.accountDetailsEntity ??
                              AccountDetailsEntity());
                  break;

                case kAccountLinkedLoanNotificationType:
                  widget.notificationListingScreenActions
                      ?.navigateToLinkedLoanScreenWithPreSelectedValues(
                          accountDetailsEntity: state.accountDetailsEntity ??
                              AccountDetailsEntity(),
                          preSelectedSearch:
                              state.selectedNotification?.loanAccountNumber ??
                                  "");
                  break;

                case kDatamartLinkedLoanNotificationType:
                  if (state.selectedNotification?.notificationSubtype == kNPA ||
                      state.selectedNotification?.notificationSubtype ==
                          kPNPA) {
                    widget.notificationListingScreenActions
                        ?.navigateToLinkedLoanScreenWithPreSelectedValuesList(
                            accountDetailsEntity: state.accountDetailsEntity ??
                                AccountDetailsEntity(),
                            preSelectedCategories: state.selectedNotification
                                        ?.notificationSubtype ==
                                    kNPA
                                ? [LinkedLoanContractStatus.npa.value]
                                : [LinkedLoanContractStatus.probableNPA.value]);
                  } else {
                    widget.notificationListingScreenActions
                        ?.navigateToLinkedLoanScreen(
                            accountDetailsEntity: state.accountDetailsEntity ??
                                AccountDetailsEntity());
                  }
                  break;

                case kPaymentLinkedLoanNotificationType:
                  widget.notificationListingScreenActions
                      ?.navigateToLinkedLoanScreenWithPreSelectedValuesList(
                          accountDetailsEntity: state.accountDetailsEntity ??
                              AccountDetailsEntity(),
                          preSelectedCategories: state.selectedNotification
                                      ?.notificationSubtype ==
                                  kNPA
                              ? [
                                  LinkedLoanContractStatus.npa.value,
                                  LinkedLoanContractStatus.badDebt.value,
                                  LinkedLoanContractStatus.disposalLoss.value,
                                ]
                              : []);
                  break;
              }
            }
            if (state.selectedNotification?.notificationType ==
                kRejectedPisNotificationType) {
              _navigateToPisDetailsScreen(
                  state.selectedNotification?.pisNumber ?? "");
            }
          }
        }, builder: (context, state) {
          return state.showLoader == true
              ? Container(
                  height: height,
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
              : Column(
                  children: [
                    FutureBuilder<bool>(
                      future: NetworkConnectivityInfo().isInternetAvailable(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const SizedBox();
                        } else if (snapshot.hasError) {
                          return const SizedBox();
                        } else {
                          return snapshot.requireData
                              ? const SizedBox()
                              : OfflineWidget(
                                  localStorage: Storage.localManager);
                        }
                      },
                    ),
                    state.notificationList.isNotEmpty
                        ? showListView(state)
                        : Center(
                            child: Container(
                              height: height,
                              child: Center(
                                child: Text(
                                  context.collectionCommonLocalization
                                      .noNotificationMessage,
                                  style: AppFonts.georamaRegular16,
                                ),
                              ),
                            ),
                          )
                  ],
                );
        }),
      ),
    );
  }

  void handleReceiptWithErrorNotification() {
    collectionGlobalNavigatorKey.currentState
        ?.popUntil((route) => route.isFirst);
    if (homeNavigatorKey.currentContext != null) {
      homeNavigatorKey.currentContext?.read<CollectionDashboardBloc>().add(
          TabChangeEvent(
              tabIndex: 3,
              depositionChipFilterType:
                  DepositionChipFilterType.receiptsWithError,
              depositionNavigatePage:
                  DepositionNavigatePage.unBatchedDepositionScreen));
    }
  }

  Widget showListView(NotificationState state) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: state.notificationList.length,
        itemBuilder: (context, index) {
          return UnReadNotificationCardWidget(state.notificationList[index],
              onTap: (item) {
            context.read<NotificationBloc>().add(
                UpdateReadStatus(notificationId: item.notificationId ?? ""));
            onTapNotificationCard(item, isOnline: state.isOffline);
          });
        });
  }

  Future<void> onTapNotificationCard(NotificationEntity item,
      {bool? isOnline, NotificationState? state}) async {
    switch (item.notificationType) {
      case kAllocatedAccountsNotificationType:
        widget.notificationListingScreenActions
            ?.navigateToAllocatedAccountsScreen(
                loanAccountNumber: item.loanAccounts?.join(",") ?? "");
        break;
      case kFESRVisitNotificationType:
      case kABMACMSRVisitNotificationType:
        if (isOnline == true) {
          widget.notificationListingScreenActions
              ?.navigateToAllocatedAccountsScreen(
                  loanAccountNumber: item.loanAccounts?.join(",") ?? "");
        }
        break;
      case kHelpdeskNotificationType:
        if (isOnline ?? false) {
          widget.notificationListingScreenActions
              ?.navigateToHelpDeskScreen(ticketId: item.ticketid ?? "");
        }
        break;
      case kDispositionLinkedLoanNotificationType:
      case kAccountLinkedLoanNotificationType:
      case kDatamartLinkedLoanNotificationType:
      case kPaymentLinkedLoanNotificationType:
        context
            .read<NotificationBloc>()
            .add(GetAccountDetails(hpaNo: item.loanAccountNumber ?? ""));
        break;

      case kReceiptWithErrorNotificationType:
        handleReceiptWithErrorNotification();
        break;
      case kReceiptWithErrorAbmAcmNotificationType:
      case kRejectedPisForAbmAcmNotificationType:
        await launchUrlString("tel://${item.contactNo}");
        break;
      case kNACHNotificationType || kFocuCustomerNotificationType:
        if (isOnline == true) {
          widget.notificationListingScreenActions
              ?.navigateToAccountDetailsScreen(
                  loanAccountNumber: item.loanAccountNumber ?? "",
                  paymentHistoryExpand: true);
        }
        break;
      case kSupervisorVisitAbmAcmNotificationType:
        widget.notificationListingScreenActions?.navigateToAccountDetailsScreen(
            loanAccountNumber: item.loanAccountNumber ?? "");
        break;
      case kSuperVisorVisitNotificationType:
        if (isOnline == true) {
          _navigateToSelectedScreen(item: item, isOnline: isOnline);
        }
        break;
      case kAssignTask:
        collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.ticketDetailScreen),
            builder: (context) {
              return AssigendTaskScreen(routeBack: widget.routeBack);
            }));
        break;
      case kCCReferredNotificationType:
        break;
    }
  }

  Future<void> _navigateToPisDetailsScreen(String pisNumber) async {
    widget.notificationListingScreenActions
        ?.navigateToPISDetailsScreen(pisNumber: pisNumber);
  }

  Future<void> _navigateToSelectedScreen(
      {NotificationEntity? item, bool? isOnline}) async {
    switch (item?.srVisitStatus) {
      case kSupervisorReviewCompletedNotificationSubType:
        widget.notificationListingScreenActions
            ?.navigateToDispositionHistoryScreen(
                loanAccountNumber: item?.loanAccountNumber ?? "");
        break;
      case kSupervisorJointNotificationSubType:
      case kSupervisorSelfNotificationSubType:
      case kFESelfNotificationSubType:
      case kAutoClosedReceivedPaymentNotificationSubType:
        widget.notificationListingScreenActions?.navigateToAccountDetailsScreen(
            loanAccountNumber: item?.loanAccountNumber ?? "");
        break;
      default:
        break;
    }
  }
}
