import "dart:io";

import "package:appcheck/appcheck.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
import "package:dynatrace_flutter_plugin/dynatrace_flutter_plugin.dart" as dt;
import "package:firebase_crashlytics/firebase_crashlytics.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/accounts/focus_allocated_accounts/presentation/ui/focus_allocated_accounts_screen.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/marque_text.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/collection_business_route/page_route_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/collection_dashboard_data_sync_info.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/timer_service.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../../accounts/allocated_accounts/filter_enum.dart";
import "../../../../accounts/allocated_accounts/filter_type.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../common/collection_summary/domain/sync_status.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../fe_tracking/presentation/ui/fe_tracking_screen.dart";
import "../../../../my_calendar/presentation/ui/my_calendar_screen.dart";
import "../../../../my_teams/presentation/ui/my_teams_details_screen.dart";
import "../../../../notifications/presentation/ui/notification_listing_screen.dart";
import "../../../../performance/presentation/ui/performance_details_screen.dart";
import "../../../../roll_rate/presentation/ui/roll_rate_screen.dart";
import "../../../../widgets/offline_widget.dart";
import "../../../data/models/quick_utilities_model.dart";
import "../../../domain/entities/home_screen_entity.dart";
import "../../../domain/entities/my_task/my_task_type.dart";
import "../../../domain/entities/performance/performance_metric_entity.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "../widgets/collection_summary/home_collection_summary_widget.dart";
import "../widgets/header/home_header_widget.dart";
import "../widgets/home_quick_utilities.dart";
import "../widgets/mytasks/home_my_tasks_widget.dart";
import "../widgets/performance/home_performance_widget.dart";
import "home_screen_search.dart";
import "package:flutter_exit_app/flutter_exit_app.dart";

class HomeScreen extends StatelessWidget {
  final Function(int) onToggleButtonTapped;
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  final Function onLogout;

  HomeScreen(
      {Key? key,
      required this.onToggleButtonTapped,
      required this.onLogout,
      this.routeBack})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => HomeScreenBloc()..add(CheckForBroadCast()),
          ),
          BlocProvider(
            create: (context) => CloudTelephonyBloc(),
          ),
        ],
        child: HomeScreenView(
          routeBack: routeBack,
          onToggleButtonTapped: onToggleButtonTapped,
          onLogout: onLogout,
        ),
      ),
    );
  }
}

class HomeScreenView extends StatefulWidget {
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  final Function(int) onToggleButtonTapped;
  final Function onLogout;

  HomeScreenView(
      {Key? key,
      required this.onToggleButtonTapped,
      required this.onLogout,
      this.routeBack})
      : super(key: key);

  final iconButton = IconButton(
      icon: const Icon(Icons.menu), tooltip: "BackIcon", onPressed: () {});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  bool isSwitched = true;

  final tileColors = [
    AppColors.primaryLightRed1,
    AppColors.primaryLightRed2,
    AppColors.primaryRedBackground1,
  ];
  TimerService? timerService;

  void _showUserAccessDialog({
    required String userAccessMessage,
  }) {
    showDialog(
        context: context,
        builder: (context) {
          return CustomDialogBoxWidget(
            title: userAccessMessage,
            image: AppAsset.technical_error,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.of(context).pop();
            },
          );
        });
  }

  @override
  void initState() {
    super.initState();
    dt.DynatraceRootAction myAction =
        dt.Dynatrace().enterAction("Entered Home Screen");
    myAction.leaveAction();
    context.read<HomeScreenBloc>().add(GetLandingCollectionsEvent());
    context.read<HomeScreenBloc>().add(UpdateNotificationCountEvent());
    context.read<HomeScreenBloc>().add(FetchUserAccessDBEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionDashboardBloc, CollectionDashboardDataState>(
        listener: (dashboardContext, dashboardState) {
      context
          .read<HomeScreenBloc>()
          .add(CollectionInboundSyncStatusEvent(status: dashboardState.status));
    }, builder: (dashboardContext, dashboardState) {
      return BlocConsumer<HomeScreenBloc, HomeScreenCompletedState>(
          listener: (context, state) async {
        // if (state.userAccessMessage != "") {
        //   _showUserAccessDialog(userAccessMessage: state.userAccessMessage);
        // }
        if (state.isBroadCastHasSeen == false &&
            state.isBroadCastEnabled != false) {
          final blocContext = dashboardContext;
          showDialog(
              barrierDismissible: false,
              context: blocContext,
              builder: (BuildContext context) {
                return CustomDialogBoxWidget(
                  title: "System Alert",
                  primaryButtonTitle:
                      context.dispositionAndDepositionLocalization.okText,
                  image: AppAsset.document_warning,
                  isCloseButtonVisible: true,
                  onCloseButtonClick: () {
                    blocContext
                        .read<HomeScreenBloc>()
                        .add(SetBroadCastSeenEvent());
                    Navigator.of(context).pop();
                  },
                  onPrimaryButtonClick: () {
                    blocContext
                        .read<HomeScreenBloc>()
                        .add(SetBroadCastSeenEvent());
                    Navigator.of(context).pop();
                  },
                  subTitle: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        text: state.broadCastMessage,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: Constants.kSize14,
                            color: context.getColor(AppColor.primary_black))),
                  ),
                );
              });
        }
        switch (state.status) {
          case HomeScreenStatus.failure:
            if (state.errorMessage.isNotEmpty) {
              CommonUtils.showSnackBar(state.errorMessage, context);
            }
            break;
          case HomeScreenStatus.urlRedirectFailure:
            CommonUtils.showSnackBar(
                context.collectionCommonLocalization.couldNotLaunch, context);
            break;
          case HomeScreenStatus.enabledDaemonApp:
            if (state.enableDaemonApp && Platform.isAndroid) {
              AppCheck()
                  .checkAvailability(AllocatedAccountsConstants.kPackage)
                  .then((app) async {
                const platform = MethodChannel("SMS_CHANNEL");
                platform
                    .invokeMethod<List<int>>("getDemonAppVersionCode")
                    .then((value) async {
                  int currentDaemonAppVersion = (value?.elementAt(0) ?? 0);
                  int smsGranted = (value?.elementAt(1) ?? 0);
                  int requiredDemonAppVersion = state.demonAppVersion ?? 0;
                  if (currentDaemonAppVersion < requiredDemonAppVersion ||
                      smsGranted < 1) {
                    await _openDeamonAppErrorScreen(context);
                  }
                });
              }).onError((error, stackTrace) async =>
                      await _openDeamonAppErrorScreen(context));
            }
            break;
          default:
            break;
        }
      }, builder: (context, state) {
        return Scaffold(
          key: const ValueKey("k_home_screen_scaffold"),
          appBar: NewDashboardAppBar(
            key: const ValueKey("k_home_screen_app_bar"),
            hasSearchIcon: true,
            onSearchIconClick: () {
              context.read<HomeScreenBloc>().add(HomeSearchIconTapEvent());
              collectionGlobalNavigatorKey.currentState
                  ?.push(MaterialPageRoute(
                      settings:
                          RouteSettings(name: AppRouteNames.homeScreenSearch),
                      builder: (bContext) {
                        return MultiBlocProvider(providers: [
                          BlocProvider.value(
                              value: BlocProvider.of<CollectionDashboardBloc>(
                                  context)),
                          BlocProvider.value(
                              value:
                                  BlocProvider.of<CloudTelephonyBloc>(context)),
                          BlocProvider.value(
                              value: BlocProvider.of<HomeScreenBloc>(context)),
                        ], child: HomeScreenSearch());
                      }))
                  .then((value) => context
                      .read<HomeScreenBloc>()
                      .add(GetLandingCollectionsEvent()));
            },
            onLogout: () {
              widget.onLogout();
            },
            onlineVisibility: true,
            isOnline: state.isNetworkStatus,
            userLoggedInName: _getUserFullName(
                UserSessionInfo().loggedInUserName, state.userInfoEntity?.name),
            hasBellIcon: true,
            notificationCount: state.notificationCount ?? 0,
            toggleVisibility:
                UserSessionInfo().loggedInUserRole != UserRole.collections
                    ? state.userInfoEntity?.userRole != UserRole.collections
                    : false,
            selectedToggle: [false, true],
            onPressed: widget.onToggleButtonTapped,
            onBellIconClick: () {
              collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
                  settings: RouteSettings(
                      name: AppRouteNames.notificationListingScreen),
                  builder: (context) {
                    return NotificationListingScreen(
                        routeBack: widget.routeBack);
                  }));
            },
          ),
          body: getHomeScreenWidget(state),
        );
      });
    });
  }

  Widget getHomeScreenWidget(HomeScreenCompletedState state) {
    HomeScreenEntity? homeScreenEntity = state.homeScreenEntity;
    if (state.showLoader == true) {
      homeScreenEntity = null;
    }
    if (CollectionDashboardDataSyncInfo().syncStatus == SyncStatus.inProgress) {
      if (timerService == null) {
        timerService = TimerService();
      }
      timerService?.startTimer(() => _timerCallBack(buildContext: context),
          kDataRefreshTimerInterval);
    } else if (CollectionDashboardDataSyncInfo().isDataRefreshStarted ==
            false &&
        (CollectionDashboardDataSyncInfo().syncStatus == SyncStatus.Success ||
            CollectionDashboardDataSyncInfo().syncStatus ==
                SyncStatus.failed)) {
      if (timerService != null) {
        _stopTimer();
      }
    }
    return CustomScrollView(
      physics: NeverScrollableScrollPhysics(),
      slivers: <Widget>[
        if (state.isBroadCastEnabled ?? false) ...{
          SliverToBoxAdapter(
              child: MarqueeTextWidget(
            text: state.broadCastMessage,
          )),
        },
        SliverAppBar(
          expandedHeight: homeScreenEntity == null
              ? Constants.kSize50
              : (homeScreenEntity.isSuperVisor
                  ? Constants.kSize50
                  : Constants.kSize150),
          backgroundColor: AppColors.primaryBlack,
          title: Container(
            alignment: Alignment.topLeft,
            child: Text(
              homeScreenEntity == null
                  ? ""
                  : (homeScreenEntity.isSuperVisor
                      ? context
                          .collectionCommonLocalization.collectionsDashboardText
                      : context.collectionCommonLocalization
                          .collectionDashboardText),
              style: TextStyle(fontSize: Constants.kSize15),
            ),
          ),
          flexibleSpace: homeScreenEntity == null
              ? null
              : (homeScreenEntity.isSuperVisor
                  ? null
                  : HomeHeaderWidget(
                      isSuperVisor: homeScreenEntity.isSuperVisor,
                      xoXoDayIncentive: homeScreenEntity.xoxodayIncentive ?? "",
                      xoXoDayUrl: homeScreenEntity.xoxodayUrl ?? "",
                      onXOXOClick: (String url) {
                        if (state.isNetworkStatus) {
                          context
                              .read<HomeScreenBloc>()
                              .add(XOXOUrlLaunchTapEvent(url: url));
                        }
                      },
                    )),
        ),
        SliverToBoxAdapter(
          child: Container(
            color: AppColors.primaryBlack,
            height: Constants.kSize20,
            child: Column(
              children: <Widget>[
                Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackgroundLightGrey,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(20.0),
                      topRight: const Radius.circular(20.0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverFillRemaining(
          child: state.showLoader == true
              ? Center(child: CustomLoadingIndicator())
              : SingleChildScrollView(
                  child: Column(
                    key: const ValueKey("k_home_screen_data_view"),
                    children: [
                      FutureBuilder<bool>(
                        future: NetworkConnectivityInfo().isInternetAvailable(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SizedBox.shrink();
                          } else if (snapshot.hasError) {
                            return const SizedBox.shrink();
                          } else {
                            return snapshot.requireData
                                ? const SizedBox.shrink()
                                : OfflineWidget(
                                    localStorage: Storage.localManager);
                          }
                        },
                      ),
                      if (state.showWidgetLoader == true) SizedBox.shrink(),
                      // SizedBox(height: Constants.kSize50),
                      state.showWidgetLoader == true
                          ? SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Constants.kPadding20,
                                  vertical: Constants.kPadding10),
                              child: Column(
                                children: [
                                  Visibility(
                                      visible: homeScreenEntity
                                              ?.performanceMetricList
                                              .isNotEmpty ??
                                          false,
                                      child: HomePerformanceWidget(
                                          isSuperVisor:
                                              homeScreenEntity?.isSuperVisor,
                                          performanceMetricList: state
                                                  .homeScreenEntity
                                                  ?.performanceMetricList ??
                                              [],
                                          isOnline: state.isNetworkStatus,
                                          onGoActionTapped: () =>
                                              _openPerformanceDetailScreen(state
                                                      .homeScreenEntity
                                                      ?.performanceMetricList ??
                                                  []))),
                                  Visibility(
                                    visible: homeScreenEntity
                                            ?.myTasksList.isNotEmpty ??
                                        false,
                                    child: HomeMyTasksWidget(
                                        myTasksEntityList:
                                            homeScreenEntity?.myTasksList ?? [],
                                        onItemSelected: (type) {
                                          switch (type) {
                                            case MyTaskType.casesToday:
                                              {
                                                collectionGlobalNavigatorKey
                                                    .currentState
                                                    ?.push(MaterialPageRoute(
                                                        settings: RouteSettings(
                                                            name: AppRouteNames
                                                                .myCalendarScreen),
                                                        builder: (context) {
                                                          return MyCalendarScreen();
                                                        }));
                                                break;
                                              }
                                            case MyTaskType.cashTobeDepositied:
                                              {
                                                _navigateToDeposition();
                                                break;
                                              }
                                            case MyTaskType.is3PlusBrokenPTP:
                                            case MyTaskType.ffContracts:
                                            case MyTaskType
                                                  .is30Plus6MOBContracts:
                                            case MyTaskType
                                                  .lastPlusCurrentMonthUnpaid:
                                            case MyTaskType.ageing1FF:
                                            case MyTaskType.ageing3FF:
                                            case MyTaskType.stage3Contracts:
                                            case MyTaskType.ageing2FF:
                                            case MyTaskType.ageing4to12FF:
                                            case MyTaskType.unpaidCCcases:
                                            case MyTaskType.repoStockCount:
                                            case MyTaskType.settlementRequest:
                                            case MyTaskType.visitRequests:
                                            case MyTaskType.repoSuggested:
                                            case MyTaskType.legalSuggested:
                                              navigateToAllocatedAccounts(type);
                                              break;
                                            case MyTaskType.fiAssigned:
                                            case MyTaskType.undefined:
                                            default:
                                              break;
                                          }
                                        }),
                                  ),
                                  Visibility(
                                    visible: homeScreenEntity
                                            ?.myCollectionSummary.isNotEmpty ??
                                        false,
                                    child: HomeCollectionSummaryWidget(
                                        status: homeScreenEntity?.syncStatus,
                                        lastSynced:
                                            homeScreenEntity?.lastSynced,
                                        isSuperVisor:
                                            homeScreenEntity?.isSuperVisor,
                                        isOnline: state.isNetworkStatus,
                                        onGoActionTapped: () async {
                                          _openMyTeamsDetailScreen()
                                              .then((value) {
                                            context.read<HomeScreenBloc>().add(
                                                FetchDashboardDetails(
                                                    userInfoEntity:
                                                        state.userInfoEntity));
                                          });
                                        },
                                        onRefreshTapped: () {
                                          CollectionDashboardDataSyncInfo()
                                              .startDataRefresh();
                                          CollectionDashboardDataSyncInfo()
                                                  .syncStatus =
                                              SyncStatus.inProgress;
                                          context
                                              .read<HomeScreenBloc>()
                                              .add(CollectionsRefreshEvent());
                                          if (timerService == null) {
                                            timerService = TimerService();
                                          }
                                          timerService?.startTimer(
                                              () => _timerCallBack(
                                                  buildContext: context),
                                              kDataRefreshTimerInterval);
                                        },
                                        myCollectionSummary: homeScreenEntity
                                                ?.myCollectionSummary ??
                                            []),
                                  ),
                                ],
                              ),
                            ),
                      if (state.showWidgetLoader == true) SizedBox.shrink(),

                      // SizedBox(height: Constants.kSize50),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: Constants.kPadding20,
                            vertical: Constants.kPadding10),
                        child: Column(
                          children: [
                            const SizedBox(height: Constants.kSize16),
                            QuickUtilitiesHeader(),
                            const SizedBox(height: Constants.kSize16),
                            QuickUtilitiesDetails(
                              isSuperVisor: homeScreenEntity?.isSuperVisor,
                              isOnline: state.isNetworkStatus,
                              onPressedTile: (menu) {
                                switch (menu) {
                                  case QuickUtilMenu.account:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .allocatedAccountsScreen),
                                            builder: (context) {
                                              return AllocatedAccountsPage(
                                                  allocatedAccountsActions:
                                                      AllocatedAccountsActions());
                                            }))
                                        .then((value) => context
                                            .read<HomeScreenBloc>()
                                            .add(GetLandingCollectionsEvent()));
                                    break;
                                  case QuickUtilMenu.rollRate:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .rollRateScreen),
                                            builder: (context) {
                                              return RollRateScreen();
                                            }))
                                        .then((value) => context
                                            .read<HomeScreenBloc>()
                                            .add(GetLandingCollectionsEvent()));
                                    break;
                                  case QuickUtilMenu.calendar:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .myCalendarScreen),
                                            builder: (context) {
                                              return MyCalendarScreen();
                                            }));
                                    break;
                                  case QuickUtilMenu.focusCustomer:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .focusAllocatedAccountsScreen),
                                            builder: (context) {
                                              return FocusAllocatedAccountsPage(
                                                allocatedAccountsActions:
                                                    AllocatedAccountsActions(),
                                              );
                                            }))
                                        .then((value) => context
                                            .read<HomeScreenBloc>()
                                            .add(GetLandingCollectionsEvent()));
                                    break;

                                  case QuickUtilMenu.feTracking:
                                    collectionGlobalNavigatorKey.currentState
                                        ?.push(MaterialPageRoute(
                                            settings: RouteSettings(
                                                name: AppRouteNames
                                                    .fETrackingScreen),
                                            builder: (context) {
                                              return FETrackingScreen();
                                            }));
                                    break;
                                  default:
                                    break;
                                }
                              },
                            ),
                            const SizedBox(height: Constants.kSize16),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        )
      ],
    );
  }

  void _stopTimer() {
    debugPrint("timerService Dashboard  $timerService");
    if (timerService != null) {
      timerService?.cancelTimer();
    }
  }

  void _timerCallBack({required BuildContext buildContext}) {
    if (CollectionDashboardDataSyncInfo().syncStatus == SyncStatus.inProgress) {
      buildContext.read<HomeScreenBloc>().add(CollectionsRefreshStatusEvent());
    } else {
      _stopTimer();
    }
  }

  String _getUserFullName(String? fullName, String? userProfileName) {
    if (userProfileName != null && userProfileName.isNotEmpty) {
      return userProfileName;
    } else {
      return fullName ?? "";
    }
  }

  void navigateToAllocatedAccounts(MyTaskType type) {
    FilterType? filterType;
    switch (type) {
      case MyTaskType.is3PlusBrokenPTP:
        filterType =
            FilterType(filterEnum: FilterEnum.threeBrokenPTP, isFilter: false);
        break;
      case MyTaskType.ffContracts:
        filterType =
            FilterType(filterEnum: FilterEnum.ffContracts, isFilter: true);
        break;
      case MyTaskType.is30Plus6MOBContracts:
        filterType = FilterType(
            filterEnum: FilterEnum.thirtyPlus6MOBContracts, isFilter: true);
        break;
      case MyTaskType.lastPlusCurrentMonthUnpaid:
        filterType = FilterType(
            filterEnum: FilterEnum.lastCurrentMonthUnpaid, isFilter: false);
        break;
      case MyTaskType.ageing1FF:
        filterType =
            FilterType(filterEnum: FilterEnum.ageing1FF, isFilter: false);
        break;
      case MyTaskType.ageing3FF:
        filterType =
            FilterType(filterEnum: FilterEnum.ageing3FF, isFilter: false);
        break;
      case MyTaskType.stage3Contracts:
        filterType =
            FilterType(filterEnum: FilterEnum.stage3contract, isFilter: false);
        break;
      case MyTaskType.ageing2FF:
        filterType =
            FilterType(filterEnum: FilterEnum.ageing2FF, isFilter: false);
        break;
      case MyTaskType.ageing4to12FF:
        filterType =
            FilterType(filterEnum: FilterEnum.ageing412FF, isFilter: false);
        break;
      case MyTaskType.settlementRequest:
        filterType = FilterType(
            filterEnum: FilterEnum.settlementRequest, isFilter: false);
        break;
      case MyTaskType.visitRequests:
        filterType =
            FilterType(filterEnum: FilterEnum.visitRequests, isFilter: false);
        break;
      case MyTaskType.repoSuggested:
        filterType =
            FilterType(filterEnum: FilterEnum.repoSuggested, isFilter: false);
        break;
      case MyTaskType.legalSuggested:
        filterType =
            FilterType(filterEnum: FilterEnum.legalSuggested, isFilter: false);
        break;
      case MyTaskType.unpaidCCcases:
        filterType =
            FilterType(filterEnum: FilterEnum.unpaidCCcases, isFilter: true);
        break;
      case MyTaskType.repoStockCount:
        filterType =
            FilterType(filterEnum: FilterEnum.repoStock, isFilter: false);
        break;
      case MyTaskType.casesToday:
        // TODO: Handle this case.
        break;
      case MyTaskType.cashTobeDepositied:
        // TODO: Handle this case.
        break;
      case MyTaskType.fiAssigned:
        // TODO: Handle this case.
        break;
      case MyTaskType.undefined:
        // TODO: Handle this case.
        break;
    }
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.allocatedAccountsScreen),
        builder: (context) {
          return AllocatedAccountsPage(
            allocatedAccountsActions: AllocatedAccountsActions(),
            selectedFilter: filterType,
          );
        }));
  }

  void _navigateToDeposition() {
    homeNavigatorKey.currentContext
        ?.read<CollectionDashboardBloc>()
        .add(TabChangeEvent(tabIndex: 3));
  }

  Future<void> _openPerformanceDetailScreen(
      List<PerformanceMetricEntity> performanceMetricList) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.performanceDetailsScreen),
        builder: (context) {
          return PerformanceDetailsScreen(
            performanceMetricList: performanceMetricList,
          );
        }));
  }

  Future _openMyTeamsDetailScreen() async {
    return collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.myTeamsDetailsScreen),
        builder: (context) {
          return MyTeamsDetailsScreen();
        }));
  }

  Future _openDeamonAppErrorScreen(BuildContext buildContext) async {
    FirebaseCrashlytics.instance.log(
        "Demon App not installed for  ${UserSessionInfo().userInfoEntity.name}: ${CommonUtils.getEmpCodeLastFourCharacters()}");
    return showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return PopScope(
          onPopInvokedWithResult: (bool didPop, Object? result) => false,
          child: CustomDialogBoxWidget(
            image: AppAsset.technical_error,
            title: context.collectionCommonLocalization.deamonAppErrorTitle,
            subTitle: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                      text: context.collectionCommonLocalization
                          .deamonAppErrorDescription,
                      style: AppFonts.georamaRegular14)
                ])),
            primaryButtonTitle: context.collectionCommonLocalization.okText,
            onPrimaryButtonClick: () {
              FlutterExitApp.exitApp();
            },
          ),
        );
      },
      barrierDismissible: false,
    );
  }

  @override
  void dispose() {
    if (timerService != null) {
      _stopTimer();
    }
    super.dispose();
  }
}
