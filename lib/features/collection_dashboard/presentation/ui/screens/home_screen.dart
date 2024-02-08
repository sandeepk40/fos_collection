import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../accounts/allocated_accounts/filter_type.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../my_calendar/presentation/bloc/my_calendar_bloc.dart";
import "../../../../my_calendar/presentation/ui/my_calendar_screen.dart";
import "../../../../deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "../../../../deposition/unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "../../../../notifications/presentation/ui/notification_listing_screen.dart";
import "../../../domain/entities/my_task/my_task_type.dart";
import "../../../../roll_rate/presentation/ui/roll_rate_screen.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "home_screen_search.dart";
import "../../../../widgets/offline_widget.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "../widgets/collection_summary/home_collection_summary_widget.dart";
import "../widgets/header/home_header_widget.dart";
import "../widgets/home_quick_utilities.dart";
import "../widgets/mytasks/home_my_tasks_widget.dart";
import "../widgets/performance/home_performance_widget.dart";

class HomeScreen extends StatelessWidget {
  final Function(int) onToggleButtonTapped;

  HomeScreen({Key? key, required this.onToggleButtonTapped}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreenView(onToggleButtonTapped: onToggleButtonTapped),
      ),
    );
  }
}

class HomeScreenView extends StatefulWidget {
  final Function(int) onToggleButtonTapped;

  HomeScreenView({Key? key, required this.onToggleButtonTapped})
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

  @override
  void initState() {
    super.initState();
    context.read<HomeScreenBloc>().add(GetLandingCollectionsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeScreenBloc, HomeScreenCompletedState>(
        listener: (context, state) {
      switch (state.status) {
        case HomeScreenStatus.failure:
          CommonUtils.showSnackBar(state.errorMessage, context);
          break;
        case HomeScreenStatus.urlRedirectFailure:
          CommonUtils.showSnackBar(
              context.collectionCommonLocalization.couldNotLaunch, context);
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
                ?.push(MaterialPageRoute(builder: (bContext) {
              return MultiBlocProvider(providers: [
                BlocProvider.value(
                    value: BlocProvider.of<CollectionDashboardBloc>(context)),
                BlocProvider.value(
                    value: BlocProvider.of<HomeScreenBloc>(context)),
              ], child: HomeScreenSearch());
            }));
          },
          onlineVisibility: true,
          isOnline: state.isNetworkStatus,
          userLoggedInName:
              _getUserFullName(loggedInUserName, state.userInfoEntity?.name),
          hasBellIcon: true,
          notificationCount: state.notificationCount ?? 0,
          toggleVisibility:
              state.userInfoEntity?.userRole != UserRole.collections,
          selectedToggle: [false, true],
          onPressed: widget.onToggleButtonTapped,
          onBellIconClick: () {
            collectionGlobalNavigatorKey.currentState
                ?.push(MaterialPageRoute(builder: (context) {
              return NotificationListingScreen();
            }));
          },
        ),
        body: getHomeScreenWidget(state),
      );
    });
  }

  Widget getHomeScreenWidget(HomeScreenCompletedState state) {
    return CustomScrollView(
      physics: NeverScrollableScrollPhysics(),
      slivers: <Widget>[
        SliverAppBar(
          expandedHeight: 150,
          backgroundColor: AppColors.primaryBlack,
          title: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context
                    .collectionCommonLocalization.collectionDashboardText),
              ],
            ),
          ),
          flexibleSpace: HomeHeaderWidget(
            xoXoDayIncentive: state.homeScreenEntity?.xoxodayIncentive ?? "",
            xoXoDayUrl: state.homeScreenEntity?.xoxodayUrl ?? "",
            onXOXOClick: (String url) {
              context
                  .read<HomeScreenBloc>()
                  .add(XOXOUrlLaunchTapEvent(url: url));
            },
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            color: AppColors.primaryBlack,
            height: Constants.kSize20,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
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
          child: SingleChildScrollView(
            child: Column(
              key: const ValueKey("k_home_screen_data_view"),
              children: [
                FutureBuilder<bool>(
                  future: NetworkConnectivityInfo().isConnected(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else if (snapshot.hasError) {
                      return const SizedBox();
                    } else {
                      return snapshot.requireData
                          ? const SizedBox()
                          : OfflineWidget(localStorage: Storage.localManager);
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Constants.kPadding20,
                      vertical: Constants.kPadding10),
                  child: Column(
                    children: [
                      Visibility(
                        visible: state.homeScreenEntity?.performanceMetricList
                                .isNotEmpty ??
                            false,
                        child: HomePerformanceWidget(
                          performanceMetricList:
                              state.homeScreenEntity?.performanceMetricList ??
                                  [],
                        ),
                      ),
                      Visibility(
                        visible:
                            state.homeScreenEntity?.myTasksList.isNotEmpty ??
                                false,
                        child: HomeMyTasksWidget(
                            myTasksEntityList:
                                state.homeScreenEntity?.myTasksList ?? [],
                            onItemSelected: (type) {
                              switch(type){
                                case MyTaskType.is3PlusBrokenPTP:
                                  {
                                    collectionGlobalNavigatorKey.currentState?.push(
                                        MaterialPageRoute(builder: (context) {
                                          return AllocatedAccountsPage(
                                            allocatedAccountsActions:
                                            AllocatedAccountsActions(), selectedFilter: FilterType.brokenPTP,);
                                        }));
                                  }
                                  break;
                                case MyTaskType.casesToday:{
                                  break;
                                }
                                case MyTaskType.cashTobeDepositied:
                                  {
                                    collectionGlobalNavigatorKey.currentState?.push(
                                        MaterialPageRoute(builder: (context) {
                                          return BlocProvider(
                                            create: (context) => DepositionBloc()
                                              ..add(GetDepositionUnBatchedPaymentsEvent()),
                                            child: UnBatchedDepositionScreen(),
                                          );
                                        }));
                                    break;
                                  }
                                case MyTaskType.ffContracts:
                                  {
                                    collectionGlobalNavigatorKey.currentState?.push(
                                        MaterialPageRoute(builder: (context) {
                                          return AllocatedAccountsPage(
                                            allocatedAccountsActions:
                                            AllocatedAccountsActions(),selectedFilter: FilterType.ffContracts,);
                                        }));
                                    break;
                                  }
                                case MyTaskType.is30Plus6MOBContracts:
                                  {
                                    collectionGlobalNavigatorKey.currentState?.push(
                                        MaterialPageRoute(builder: (context) {
                                          return AllocatedAccountsPage(
                                            allocatedAccountsActions:
                                            AllocatedAccountsActions(),selectedFilter: FilterType.is30Plus6MOBContracts,);
                                        }));
                                    break;
                                  }
                                case MyTaskType.lastPlusCurrentMonthUnpaid:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.ageing1FF:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.ageing3FF:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.stage3Contracts:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.ageing2FF:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.unpaidCCcases:
                                  {
                                    break;
                                  }
                                case MyTaskType.ageing4to12FF:
                                  {
                                    // collectionGlobalNavigatorKey.currentState?.push(
                                    //     MaterialPageRoute(builder: (context) {
                                    //       return AllocatedAccountsPage(
                                    //         allocatedAccountsActions:
                                    //         AllocatedAccountsActions());
                                    //     }));
                                    break;
                                  }
                                case MyTaskType.fiAssigned:
                                  {
                                    break;
                                  }
                                case MyTaskType.repoStock:
                                  {
                                    break;
                                  }
                                case MyTaskType.undefined:
                                  {
                                    break;
                                  }
                                default:
                                  break;
                              }
                            }),
                      ),
                      Visibility(
                        visible: state.homeScreenEntity?.myCollectionSummary
                                .isNotEmpty ??
                            false,
                        child: HomeCollectionSummaryWidget(
                            myCollectionSummary:
                                state.homeScreenEntity?.myCollectionSummary ??
                                    []),
                      ),
                      Column(
                        children: [
                          const SizedBox(height: Constants.kSize16),
                          const QuickUtilitiesHeader(),
                          const SizedBox(height: Constants.kSize16),
                          QuickUtilitiesDetails(
                            onPressedTile: (index) {
                              switch (index) {
                                case 0:
                                  collectionGlobalNavigatorKey.currentState
                                      ?.push(
                                          MaterialPageRoute(builder: (context) {
                                    return AllocatedAccountsPage(
                                        allocatedAccountsActions:
                                            AllocatedAccountsActions());
                                  })).then((value) => context
                                          .read<HomeScreenBloc>()
                                          .add(GetLandingCollectionsEvent()));
                                  break;
                                case 1:
                                  collectionGlobalNavigatorKey.currentState
                                      ?.push(
                                          MaterialPageRoute(builder: (context) {
                                    return RollRateScreen();
                                  })).then((value) => context
                                          .read<HomeScreenBloc>()
                                          .add(GetLandingCollectionsEvent()));
                                  ;
                                  break;
                                case 2:
                                  collectionGlobalNavigatorKey.currentState
                                      ?.push(
                                          MaterialPageRoute(builder: (context) {
                                    return MyCalendarScreen();
                                  }));
                                  ;
                                  break;
                                default:
                                  break;
                              }
                            },
                          ),
                          const SizedBox(height: Constants.kSize16),
                        ],
                      ),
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

  String _getUserFullName(String? fullName, String? userProfileName) {
    if (userProfileName != null && userProfileName.isNotEmpty) {
      return userProfileName;
    } else {
      return fullName ?? "";
    }
  }
}
