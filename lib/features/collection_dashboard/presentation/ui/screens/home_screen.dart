import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/new_dashboard_appbar_widget.dart";
import "package:dls/widgets/toggle_button/toggle_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";

import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../../../notifications/presentation/ui/notification_listing_screen.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "home_screen_search.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/utils/common_utils.dart";

import "../../../../widgets/offline_widget.dart";
import "../widgets/home_quick_utilities.dart";
import "../../bloc/home/home_screen_bloc.dart";

class HomeScreen extends StatelessWidget {
  final Function(int) onToggleButtonTapped;

  HomeScreen({Key? key, required this.onToggleButtonTapped}) : super(key: key);

/*  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreenView(onToggleButtonTapped: onToggleButtonTapped),
      ),
    );
  }*/

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CollectionDashboardBloc, CollectionDashboardState>(
          listener: (context, state) {
            if(state is CollectionDashboardDataState && state.status == CollectionDashboardStatus.loaded){
              context
                  .read<CollectionDashboardBloc>()
                  .add(FetchNotificationEvent());
            }
            if(state is CollectionDashboardDataState && state.status == CollectionDashboardStatus.notificationsFetched) {
              context
                  .read<HomeScreenBloc>()
                  .add(UpdateNotificationCountEvent());
            }
          },
        ),
        BlocListener<HomeScreenBloc, HomeScreenCompletedState>(
          listener: (context, state) {
              context
                  .read<HomeScreenBloc>()
                  .add(UpdateNotificationCountEvent());
          },
        )
      ],
      child:Scaffold(
        body: BlocProvider(
          create: (context) => HomeScreenBloc(),
          child: HomeScreenView(onToggleButtonTapped: onToggleButtonTapped),
        ),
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
      if (state.status == HomeScreenStatus.failure) {
        CommonUtils.showSnackBar(state.errorMessage, context);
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
    /*if (state.status == HomeScreenStatus.initial ||
        state.status == HomeScreenStatus.loading) {
      return CustomLoadingIndicator(key:  const ValueKey("k_home_screen_loading_indicator"),
      );
    } else if (state.status == HomeScreenStatus.failure) {
      return SizedBox(
          key:  const ValueKey("k_home_screen_failure"));
    } else {*/
    return Column(
      key: const ValueKey("k_home_screen_data_view"),
      children: [
        const SizedBox(height: Constants.kSize16),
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
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryDarkBlack)),
                    child: Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Udaan Logo Home Screen",
                            style: AppFonts.georamaSemiBold16),
                        Text("Under Construction",
                            style: AppFonts.georamaRegular14),
                      ],
                    )),
                  ),
                ),
                const SizedBox(height: Constants.kSize16),
                const QuickUtilitiesHeader(),
                const SizedBox(height: Constants.kSize16),
                QuickUtilitiesDetails(
                  onPressedTile: (index) {
                    if (index == 0) {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(builder: (bContext) {
                        return MultiBlocProvider(
                            providers: [
                              BlocProvider.value(
                                  value:
                                      BlocProvider.of<CollectionDashboardBloc>(
                                          context)),
                            ],
                            child: AllocatedAccountsPage(
                                allocatedAccountsActions:
                                    AllocatedAccountsActions(),
                                isNavigatedFromHome: true));
                      }));
                    }
                  },
                ),
                const SizedBox(height: Constants.kSize16),
              ],
            ),
          ),
        ),
      ],
    );
    //}
  }
}

String _getUserFullName(String? fullName, String? userProfileName) {
  if (userProfileName != null && userProfileName.isNotEmpty) {
    return userProfileName;
  } else {
    return fullName ?? "";
  }
}

Future<bool> getNetworkStatus() async {
  return NetworkConnectivityInfo().isConnected();
}

class HomePerformanceHeader extends StatelessWidget {
  final String incentive;
  final double collectionEfficiency;
  final double cdEfficiency;
  final double forwardFlow;
  final double mobValue;

  const HomePerformanceHeader({
    super.key,
    required this.incentive,
    required this.collectionEfficiency,
    required this.cdEfficiency,
    required this.forwardFlow,
    required this.mobValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.black,
        height: Constants.kSize180,
        child: Stack(
          alignment: AlignmentDirectional.topCenter,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context
                          .collectionCommonLocalization.collectionDashboardText,
                      style: TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryWhite,
                          fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                      child: Text(
                        incentive,
                        style: TextStyle(
                            fontSize: 24,
                            color: AppColors.primaryWhite,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                      child: Text(
                        "Incentive this month",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryWhite),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Icon(
                          Icons.arrow_right,
                          size: Constants.kSize40,
                          color: Colors.white, //<-- SEE HERE
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 40,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20))),
              ),
            ),
          ],
        ));
  }
}

class HomePerformanceCard extends StatelessWidget {
  const HomePerformanceCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: Constants.kSize20, vertical: Constants.kSize12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 1.0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: Constants.kSize4),
            Row(
              children: [
                const Icon(
                  Icons.auto_graph,
                  size: Constants.kSize14,
                  color: Colors.black, //<-- SEE HERE
                ),
                const SizedBox(
                  width: Constants.kSize8,
                ),
                Text(
                  "Performance",
                  style: TextStyle(
                      fontSize: Constants.kSize14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGrey),
                ),
              ],
            ),
            const SizedBox(height: Constants.kSize12),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "Collection efficiency",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                      const SizedBox(height: Constants.kSize12),
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "Forward flow",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "CD efficiency",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: AppColors.primaryDarkGrey),
                      ),
                      const SizedBox(height: Constants.kSize12),
                      Text(
                        "XX.XX%",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                      Text(
                        "30+6 MOB",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            color: AppColors.primaryDarkGrey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeSecondHeader extends StatelessWidget {
  final String title;
  final bool isOffline;
  final int roleCount;
  int? selectedRole;

  HomeSecondHeader(
      {super.key,
      required this.title,
      this.isOffline = false,
      this.roleCount = 0,
      this.selectedRole = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: Constants.kSize50,
      padding: const EdgeInsets.only(left: Constants.kSize20),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Row(children: [
              Icon(
                Icons.person_2_outlined,
                color: AppColors.primaryLightGrey1, //TODO homePageTextColor
              ),
              const SizedBox(width: Constants.kSize4),
              Text(
                title,
                style: TextStyle(
                    fontSize: Constants.kSize16,
                    color:
                        AppColors.primaryLightGrey1), //TODO homePageTextColor
              ),
              const SizedBox(width: Constants.kSize4),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isOffline
                      ? AppColors.primaryDisabledGrey
                      : AppColors.secondaryGreen,
                ),
              ),
            ]),
          ),
          Visibility(
            visible: roleCount > 1,
            child: ToggleButtonWidget(
                selectedToggle: [true, false],
                onToggleSelectioncallback: (num) {}),
          )
        ],
      ),
    );
  }
}
