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
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../accounts/linked_loan/domain/entities/linked_loan_entity.dart";
import "../../../accounts/linked_loan/presentation/ui/linked_loan_screen.dart";
import "../../../collection_dashboard/presentation/bloc/collection_dashboard_bloc.dart";
import "../../../deposition/pis_details/data/model/pis_details_request_model.dart";
import "../../../deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../deposition/pis_details/presentation/ui/pis_details_screen.dart";
import "../../../disposition/history/presentation/bloc/disposition_history_bloc.dart";
import "../../../disposition/history/presentation/ui/disposition_history_screen.dart";
import "../../../helpdesk/ticket_detail/presentation/ui/ticket_detail_screen.dart";
import "../../../widgets/offline_widget.dart";
import "../../domain/entities/notification_entity.dart";
import "../bloc/notification_bloc.dart";
import "component/un_read_notification_widget.dart";

class NotificationListingScreen extends StatelessWidget {
  const NotificationListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationBloc()..add(GetInitialValues()),
      child: NotificationListingScreenView(),
    );
  }
}

class NotificationListingScreenView extends StatefulWidget {
  const NotificationListingScreenView({Key? key}) : super(key: key);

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
                  collectionGlobalNavigatorKey.currentState?.push(
                    MaterialPageRoute(
                      builder: (context) => LinkedLoanScreen(
                        accountDetailsEntity: state.accountDetailsEntity ??
                            AccountDetailsEntity(),
                      ),
                    ),
                  );
                  break;

                case kAccountLinkedLoanNotificationType:
                  collectionGlobalNavigatorKey.currentState?.push(
                    MaterialPageRoute(
                      builder: (context) => LinkedLoanScreen(
                        accountDetailsEntity: state.accountDetailsEntity ??
                            AccountDetailsEntity(),
                        preSelectedSearch:
                            state.selectedNotification?.loanAccountNumber,
                      ),
                    ),
                  );
                  break;

                case kDatamartLinkedLoanNotificationType:
                  if (state.selectedNotification?.notificationSubtype == kNPA ||
                      state.selectedNotification?.notificationSubtype ==
                          kPNPA) {
                    collectionGlobalNavigatorKey.currentState?.push(
                      MaterialPageRoute(
                        builder: (context) => LinkedLoanScreen(
                          accountDetailsEntity: state.accountDetailsEntity ??
                              AccountDetailsEntity(),
                          preSelectedCategories: state.selectedNotification
                                      ?.notificationSubtype ==
                                  kNPA
                              ? [LinkedLoanContractStatus.npa.value]
                              : [LinkedLoanContractStatus.probableNPA.value],
                        ),
                      ),
                    );
                  } else {
                    collectionGlobalNavigatorKey.currentState?.push(
                      MaterialPageRoute(
                        builder: (context) => LinkedLoanScreen(
                          accountDetailsEntity: state.accountDetailsEntity ??
                              AccountDetailsEntity(),
                        ),
                      ),
                    );
                  }
                  break;

                case kPaymentLinkedLoanNotificationType:
                  collectionGlobalNavigatorKey.currentState?.push(
                    MaterialPageRoute(
                      builder: (context) => LinkedLoanScreen(
                        accountDetailsEntity: state.accountDetailsEntity ??
                            AccountDetailsEntity(),
                        preSelectedCategories:
                            state.selectedNotification?.notificationSubtype ==
                                    kNPA
                                ? [
                                    LinkedLoanContractStatus.npa.value,
                                    LinkedLoanContractStatus.badDebt.value,
                                    LinkedLoanContractStatus.disposalLoss.value,
                                  ]
                                : [],
                      ),
                    ),
                  );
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
        collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return AllocatedAccountsPage(
              allocatedAccountsActions: AllocatedAccountsActions(),
              hpaNumbers: item.loanAccounts?.join(",") ?? "");
        }));
        break;
      case kFESRVisitNotificationType:
      case kABMACMSRVisitNotificationType:
        if (isOnline == true) {
          collectionGlobalNavigatorKey.currentState
              ?.push(MaterialPageRoute(builder: (context) {
            return AllocatedAccountsPage(
                allocatedAccountsActions: AllocatedAccountsActions(),
                hpaNumbers: item.loanAccounts?.join(",") ?? "");
          }));
        }
        break;
      case kHelpdeskNotificationType:
        if (isOnline ?? false) {
          collectionGlobalNavigatorKey.currentState
              ?.push(MaterialPageRoute(builder: (context) {
            return TicketDetailScreen(ticketId: item.ticketid ?? "");
          }));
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
      case kNACHNotificationType:
        if (isOnline == true) {
          _navigateToAccountDetailsScreen(
              loanAccountNumber: item.loanAccountNumber ?? "",
              paymentHistoryExpand: true);
        }
        break;
      case kSupervisorVisitAbmAcmNotificationType:
        _navigateToAccountDetailsScreen(
            loanAccountNumber: item.loanAccountNumber ?? "");
        break;
      case kSuperVisorVisitNotificationType:
        _navigateToSelectedScreen(item: item, isOnline: isOnline);
        break;
      case kCCReferredNotificationType:
        break;
    }
  }

  Future<void> _navigateToAccountDetailsScreen(
      {required String loanAccountNumber,
      bool paymentHistoryExpand = false}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
              hpaNumber: loanAccountNumber,
              contactNumbers: [],
              userName: "",
              customerEmail: "",
              contactAddresses: [],
              paymentHistoryExpand: paymentHistoryExpand);
        }));
  }

  Future<void> _navigateToPisDetailsScreen(String pisNumber) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return BlocProvider(
            create: (context) => PISDetailsBloc()
              ..add(
                GetPISDetailsEvent(
                  pisDetailsRequestModel:
                      PISDetailsRequestModel(payInSlipNo: pisNumber),
                ),
              ),
            child: PISDetailsScreen(),
          );
        },
      ),
    );
  }

  Future<void> _navigateToSelectedScreen(
      {NotificationEntity? item, bool? isOnline}) async {
    switch (item?.srVisitStatus) {
      case kSupervisorReviewCompletedNotificationSubType:
        if (isOnline == true) {
          collectionGlobalNavigatorKey.currentState
              ?.push(MaterialPageRoute(builder: (buildContext) {
            return BlocProvider(
              create: (buildContext) => DispositionHistoryBloc()
                ..add(
                    IntialDataEvent(hpaNumber: item?.loanAccountNumber ?? "")),
              child: DispositionHistoryScreen(),
            );
          }));
        }
        break;
      case kSupervisorJointNotificationSubType:
      case kSupervisorSelfNotificationSubType:
      case kFESelfNotificationSubType:
      case kAutoClosedReceivedPaymentNotificationSubType:
        _navigateToAccountDetailsScreen(
            loanAccountNumber: item?.loanAccountNumber ?? "");
        break;
      default:
        break;
    }
  }
}
