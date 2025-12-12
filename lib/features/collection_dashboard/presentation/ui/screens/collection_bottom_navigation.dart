import "dart:io";
import "package:url_launcher/url_launcher.dart" as urlLauncher;
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/widgets/bottom_navigation_bar/bottom_navigation_bar_widget.dart";
import "package:dls/widgets/more_utilities/utilities_grid.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/collection_business_route/page_route_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../activities_list/presentation/ui/activities_list_screen.dart";
import "../../../../assigned_task/presentation/ui/assigned_task_screen.dart";
import "../../../../common/services/data/respository_impl/remote_config_repository_impl.dart";
import "../../../../common/services/domain/repository/remote_config_repository.dart";
import "../../../../common/user/data/models/user_info_response_model.dart";
import "../../../../common/user/user_info_imports.dart";
import "../../../../deposition/unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "../../../../deposition/unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "../../../../helpdesk/helpdesk/presentation/ui/helpdesk_ticket_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "../../../../hpa_search/presentation/ui/hpa_search_screen.dart";
import "../../../../non_customer_visit/presentation/ui/non_customer_visit_screen.dart";
import "../../../../quick_links/presentation/ui/quick_links_screen.dart";
import "../../../../srp/presentation/ui/srp_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/user_restrictions_dialog_helper.dart";

import "app_inaccessible_screen.dart";
import "home_screen.dart";

class CollectionBottomNavigationView extends StatefulWidget {
  CollectionBottomNavigationView(
      {Key? key,
      required this.onCollectionToggleCallback,
      required this.onLogout,
      this.routeBack})
      : super(key: key);
  final Function(int) onCollectionToggleCallback;
  final void Function({required PageRouteEntity pageRoute})? routeBack;

  final Function onLogout;

  @override
  State<CollectionBottomNavigationView> createState() =>
      _CollectionBottomNavigationViewState();
}

class _CollectionBottomNavigationViewState
    extends State<CollectionBottomNavigationView>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late final TabController _utilitiesTabController;
  final _currentPageNotifier = ValueNotifier<int>(0);
  late double screenSizeWidth;
  int previousTabIndex = 0;
  int tabIndexOnChanged = 0;
  final GlobalKey<ScaffoldState> _key = GlobalKey<ScaffoldState>();
  PersistentBottomSheetController? sheetController;
  List<BottomNavigationBarItem> bottomList = <BottomNavigationBarItem>[];
  late RemoteConfigRepository remoteConfigRepository;

  @override
  void initState() {
    super.initState();

    context.read<CollectionDashboardBloc>().add(TabChangeEvent(tabIndex: 0));
    context.read<CollectionDashboardBloc>().add(StartAccountSyncEvent());

    _tabController = TabController(
        length: 5, vsync: this, initialIndex: _currentPageNotifier.value);
    _utilitiesTabController = TabController(length: 2, vsync: this);
    remoteConfigRepository = RemoteConfigRepositoryImpl();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _getBottomListItems(context);
  }

  @override
  Widget build(BuildContext context) {
    screenSizeWidth = MediaQuery.of(context).size.width;
    return BlocConsumer<CollectionDashboardBloc, CollectionDashboardDataState>(
      listener: (context, state) {
        bool isOnline = state.isOffline;
        if (state.status == CollectionDashboardStatus.appInaccessible) {
          collectionGlobalNavigatorKey.currentState?.pushReplacement(
              MaterialPageRoute(
                  settings:
                      RouteSettings(name: AppRouteNames.appInaccessibleScreen),
                  builder: (context) {
                    return AppInaccessibleScreen();
                  }));
        }
        if (state.tabIndex == 3) {
          _currentPageNotifier.value = state.tabIndex;
          _tabController.animateTo(state.tabIndex);
        }
        var toastMessage = state.toastMessage;
        if (toastMessage != null) {
          context.showSnackBarView(
              getToastMessage(message: toastMessage, context: context));
        }
        if (state.visitToBaseStatus == VisitToBaseStatus.success) {
          showVisitToBaseStatusDialog(buildContext: context, isSuccess: true);
        }
        if (state.visitToBaseStatus == VisitToBaseStatus.failure) {
          showVisitToBaseStatusDialog(buildContext: context);
        }
        if (state.alert == CollectionDashboardAlert.uploadSuccess) {
          UserRestrictionsDialogHelper.showPopupForMoreScreen(
              context,
              context.collectionCommonLocalization.debugSuccessTitle,
              context.collectionCommonLocalization.debugSuccessSubTitle);
        } else if (state.alert == CollectionDashboardAlert.noLogToUpload) {
          UserRestrictionsDialogHelper.showPopupForMoreScreen(
              context, context.collectionCommonLocalization.noLogFound, "");
        } else if (state.alert == CollectionDashboardAlert.lockUser) {
          showLockUserDialog(context);
        }
        if (state.tabIndex == 4 && tabIndexOnChanged != 4) {
          showMoreUtilities(isOnline: isOnline);
        } else {
          if (state.tabIndex != 4) {
            sheetController?.close();
          }
        }
        tabIndexOnChanged = state.tabIndex;
      },
      builder: (context, state) {
        bool isOnline = state.isOffline;
        return Stack(
          children: state.status != CollectionDashboardStatus.appInaccessible ||
                  state.status != CollectionDashboardStatus.initial
              ? [
                  Scaffold(
                    key: _key,
                    body: TabBarView(
                      controller: _tabController,
                      physics: NeverScrollableScrollPhysics(),
                      children: [
                        SectionContainer(
                          navigatorKey: homeNavigatorKey,
                          childWidget: MultiBlocProvider(
                            providers: [
                              BlocProvider.value(
                                  value:
                                      BlocProvider.of<CollectionDashboardBloc>(
                                          context))
                            ],
                            child: HomeScreen(
                              routeBack: widget.routeBack,
                              onToggleButtonTapped: (value) {
                                widget.onCollectionToggleCallback(value);
                              },
                              onLogout: () {
                                widget.onLogout();
                              },
                            ),
                          ),
                        ),
                        SectionContainer(
                          navigatorKey: dispositionNavigatorKey,
                          childWidget: BlocProvider(
                            create: (context) => HpaSearchBloc(),
                            child: HpaSearchScreen(
                                navigationFrom: NavigationFrom.ptpMomBottomTab),
                          ),
                        ),
                        SectionContainer(
                          navigatorKey: paymentNavigatorKey,
                          childWidget: BlocProvider(
                            create: (context) => HpaSearchBloc(),
                            child: HpaSearchScreen(
                                navigationFrom:
                                    NavigationFrom.paymentBottomTab),
                          ),
                        ),
                        SectionContainer(
                          navigatorKey: depositionNavigatorKey,
                          childWidget: BlocProvider(
                            create: (context) => DepositionBloc()
                              ..add(
                                GetDepositionUnBatchedPaymentsEvent(
                                    depositionChipFilterType:
                                        state.depositionChipFilterType,
                                    navigateTo: state.depositionNavigatePage),
                              ),
                            child: DepositionScreen(),
                          ),
                        ),
                        Scaffold(),
                      ],
                    ),
                    bottomNavigationBar: ValueListenableBuilder(
                        valueListenable: _currentPageNotifier,
                        builder:
                            (BuildContext context, int status, Widget? child) {
                          return Stack(
                            children: [
                              BottomTabBarWidget(
                                selectedItemColour:
                                    context.getColor(AppColor.primary_red),
                                unSelectedItemColour: context
                                    .getColor(AppColor.primary_dark_grey),
                                bottomListItems: bottomList,
                                selectedIndex: _currentPageNotifier.value,
                                onTapped: (index) {
                                  if (!isOnline && index == 3) {
                                    return;
                                  }
                                  if (index != _currentPageNotifier.value) {
                                    previousTabIndex =
                                        _currentPageNotifier.value;
                                    _currentPageNotifier.value = index;
                                  }
                                  _tabController.animateTo(index);
                                  context
                                      .read<CollectionDashboardBloc>()
                                      .add(TabChangeEvent(tabIndex: index));

                                  if (index == 0) {
                                    context
                                        .read<CollectionDashboardBloc>()
                                        .add(FetchNotificationEvent());
                                  }
                                },
                              ),
                              Positioned(
                                top: 0,
                                left: screenSizeWidth /
                                        5 *
                                        (_currentPageNotifier.value + 0.5) -
                                    screenSizeWidth / 20,
                                child: Center(
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.primaryRed,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(
                                                Constants.kSize10),
                                            bottomRight: Radius.circular(
                                                Constants.kSize10))),
                                    width: screenSizeWidth /
                                        (bottomList.length * 2),
                                    height: Constants.kSize4,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                  ),
                  if (state.status != CollectionDashboardStatus.loaded ||
                      state.isShowLoader == true) ...[
                    Container(
                      color: Colors.transparent,
                    )
                  ]
                ]
              : [Scaffold()],
        );
      },
    );
  }

  void showMoreUtilities({required bool isOnline}) {
    sheetController = _key.currentState?.showBottomSheet(
      constraints: BoxConstraints(
        maxHeight: Platform.isAndroid
            ? MediaQuery.of(context).size.height > Constants.kMinHeightMobile
                ? Constants.kSiz350
                : Constants.kSize280
            : MediaQuery.of(context).size.height > Constants.kMinHeightMobile
                ? Constants.kSiz380
                : Constants.kSiz340,
        minHeight: Platform.isAndroid
            ? MediaQuery.of(context).size.height > Constants.kMinHeightMobile
                ? Constants.kSiz350
                : Constants.kSize280
            : MediaQuery.of(context).size.height > Constants.kMinHeightMobile
                ? Constants.kSiz380
                : Constants.kSiz340,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Constants.kBorderRadius16),
          topRight: Radius.circular(Constants.kBorderRadius16),
        ),
      ),
      (context) => getBottomSheetWidget(isOnline: isOnline),
    );
    sheetController?.closed.then((value) {
      // Navigator.pop(context);
    });
  }

  void _getBottomListItems(BuildContext context) {
    if (bottomList.isEmpty) {
      bottomList = <BottomNavigationBarItem>[
        BottomNavigationBarItem(
            icon: Column(
              children: [
                Icon(FOSIcons.home_icon),
                SizedBox(height: Constants.kSize8)
              ],
            ),
            label: context.collectionCommonLocalization.homeBottomBarText),
        BottomNavigationBarItem(
            icon: Column(
              children: [
                Icon(FOSIcons.bx_edit),
                SizedBox(height: Constants.kSize8)
              ],
            ),
            label: context.collectionCommonLocalization.ptpMomBottomBarText),
        BottomNavigationBarItem(
          icon: Column(
            children: [
              Icon(FOSIcons.coin_rupee),
              SizedBox(height: Constants.kSize8)
            ],
          ),
          label: context.collectionCommonLocalization.paymentBottomBarText,
        ),
        BottomNavigationBarItem(
          icon: Column(
            children: [
              Icon(FOSIcons.bank_line),
              SizedBox(height: Constants.kSize8)
            ],
          ),
          label: context.collectionCommonLocalization.depositionBottomBarText,
        ),
        BottomNavigationBarItem(
          icon: Column(
            children: [
              Icon(FOSIcons.more_icon),
              SizedBox(height: Constants.kSize8)
            ],
          ),
          label: context.collectionCommonLocalization.moreBottomBarText,
        )
      ];
    }
  }

  String getToastMessage(
      {required CollectionDashboardToastMessage message,
      required BuildContext context}) {
    switch (message) {
      case CollectionDashboardToastMessage.outboundSyncStarted:
        return context
            .collectionCommonLocalization.outboundSynchronizationStarted;
      case CollectionDashboardToastMessage.outboundSyncInProgress:
        return context
            .collectionCommonLocalization.outboundSynchronizationInProgress;
      case CollectionDashboardToastMessage.outboundSyncFinished:
        return context
            .collectionCommonLocalization.outboundSynchronizationFinished;
      case CollectionDashboardToastMessage.outboundSyncFailed:
        return context
            .collectionCommonLocalization.outboundSynchronizationFailed;
      case CollectionDashboardToastMessage.uploadPartialSuccess:
        return context.collectionCommonLocalization.failureText;
      case CollectionDashboardToastMessage.uploadFailure:
        return context.collectionCommonLocalization.failureText;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _utilitiesTabController.dispose();
    super.dispose();
  }

  ClipRRect getBottomSheetWidget({required bool isOnline}) {
    final userInfoEntity = UserSessionInfo().userInfoEntity;
    List<Reportee> reporteeList = userInfoEntity.reporteesList ?? [];
    final bool addNonCustomerVisitUtility = reporteeList.isNotEmpty;
    final List<IconData> utilitiesFirstPage = [
      FOSIcons.suggested_route_plan,
      FOSIcons.support_agent_black,
      FOSIcons.upload_icon,
      FOSIcons.assignee_icon,
      FOSIcons.pending_actions_black,
      FOSIcons.ep_location,
    ];

    final List<IconData> utilitiesSecondPage = [
      FOSIcons.handshake_black,
      FOSIcons.suggested_route_plan,
      FOSIcons.link,
      if (addNonCustomerVisitUtility) FOSIcons.ep_location,
    ];

    final List<String> gridFirstTitleList = [
      context.collectionCommonLocalization.suggestedRoutePlan,
      context.collectionCommonLocalization.helpdeskText,
      context.collectionCommonLocalization.uploadDebugText,
      kAssignedTask,
      pdd,
      context.collectionCommonLocalization.visitToBase,
    ];

    final List<String> gridSecondTitleList = [
      context.collectionCommonLocalization.referToWin,
      listOfActivities,
      context.collectionCommonLocalization.quickLink,
      if (addNonCustomerVisitUtility)
        context.collectionCommonLocalization.nonCustomerVisit,
    ];

    final List<String> networkSensitiveMenuOptions = [
      context.collectionCommonLocalization.suggestedRoutePlan,
      context.collectionCommonLocalization.helpdeskText,
      context.collectionCommonLocalization.quickLink,
      pdd,
      context.collectionCommonLocalization.referToWin,
    ];

    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(Constants.kSize16),
        topRight: Radius.circular(Constants.kSize16),
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(Constants.kBorderOpacity01),
              blurRadius: Constants.kBorderRadius4,
              offset: Offset(Constants.kElevation0, -Constants.kSize2),
            ),
          ],
          color: context.getColor(AppColor.primary_white),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: Constants.kPadding10,
            horizontal: Constants.kPadding28,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.collectionCommonLocalization.utilitiesText,
                    style: AppFonts.georamaRegular20
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                    onPressed: () {
                      tabIndexOnChanged = previousTabIndex;
                      _currentPageNotifier.value = previousTabIndex;
                      Navigator.pop(context);
                      _tabController.animateTo(previousTabIndex);
                    },
                    icon: Icon(
                      Icons.clear,
                      size: Constants.kSize28,
                      color: context.getColor(AppColor.primary_black),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: Constants.kSize4,
              ),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      flex: 9,
                      child: Column(
                        children: [
                          Expanded(
                            child: TabBarView(
                                controller: _utilitiesTabController,
                                children: [
                                  UtilitiesGrid(
                                    isOnline: isOnline,
                                    networkSensitiveMenuOptions:
                                        networkSensitiveMenuOptions,
                                    gridFirstTitle: gridFirstTitleList,
                                    gridOneIconList: utilitiesFirstPage,
                                    onTap: (index) {
                                      switch (index) {
                                        case 0:
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                settings: RouteSettings(
                                                    name: AppRouteNames
                                                        .sRPScreen),
                                                builder: (context) =>
                                                    SRPScreen()),
                                          );
                                          break;
                                        case 1:
                                          {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  settings: RouteSettings(
                                                      name: AppRouteNames
                                                          .helpDeskScreen),
                                                  builder: (context) =>
                                                      HelpDeskScreen()),
                                            );
                                          }
                                          break;
                                        case 2:
                                          {
                                            context
                                                .read<CollectionDashboardBloc>()
                                                .add(UploadDebugEvent());
                                          }
                                          break;
                                        case 3:
                                          {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  settings: RouteSettings(
                                                      name: AppRouteNames
                                                          .helpDeskScreen),
                                                  builder: (context) =>
                                                      AssigendTaskScreen(
                                                          routeBack: widget
                                                              .routeBack)),
                                            );
                                          }

                                          break;
                                        case 4:
                                          {
                                            launchPDDUrl();
                                          }
                                        case 5:
                                          {
                                            showVisitToBaseDialog(context);
                                          }
                                          break;
                                      }
                                    },
                                  ),
                                  UtilitiesGrid(
                                    isOnline: isOnline,
                                    networkSensitiveMenuOptions:
                                        networkSensitiveMenuOptions,
                                    gridOneIconList: utilitiesSecondPage,
                                    gridFirstTitle: gridSecondTitleList,
                                    onTap: (index) {
                                      switch (index) {
                                        case 0:
                                          context
                                              .read<CollectionDashboardBloc>()
                                              .add(HandleReferToWin());
                                          break;
                                        case 1:
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ActivitiesListScreen()),
                                          );
                                        case 2:
                                          collectionGlobalNavigatorKey
                                              .currentState
                                              ?.push(MaterialPageRoute(
                                                  settings: RouteSettings(
                                                      name: AppRouteNames
                                                          .quickLinksScreen),
                                                  builder: (context) {
                                                    return QuickLinksScreen();
                                                  }));
                                          break;
                                        case 3:
                                          if (addNonCustomerVisitUtility ==
                                              false) {
                                            return;
                                          }
                                          collectionGlobalNavigatorKey
                                              .currentState
                                              ?.push(MaterialPageRoute(
                                                  settings: RouteSettings(
                                                      name: AppRouteNames
                                                          .nonCustomerVisitScreen),
                                                  builder: (context) {
                                                    return NonCustomerVisitPage();
                                                  }));
                                          break;
                                      }
                                    },
                                  )
                                ]),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabPageSelector(
                        controller: _utilitiesTabController,
                        selectedColor:
                            context.getColor(AppColor.secondary_blue),
                        borderStyle: BorderStyle.none,
                        color: context.getColor(AppColor.primary_light_grey1),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future showLockUserDialog(BuildContext buildContext) {
    return showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return PopScope(
          onPopInvoked: (didPop) => false,
          child: CustomDialogBoxWidget(
            image: AppAsset.withdraw_prompt,
            title: context.collectionCommonLocalization.accessDisabled,
            subTitle: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                      text: context.collectionCommonLocalization
                          .youUsedApplicationInOfflineModeBeyondLimit,
                      style: AppFonts.georamaRegular14)
                ])),
            primaryButtonTitle:
                context.collectionCommonLocalization.raiseATicketText,
            onPrimaryButtonClick: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    settings: RouteSettings(name: AppRouteNames.helpDeskScreen),
                    builder: (context) => const HelpDeskScreen()),
              );
            },
          ),
        );
      },
      barrierDismissible: false,
    );
  }

  Future<void> launchPDDUrl() async {
    String? pdd = (await remoteConfigRepository.getRemoteConfigData()).pddUrl;
    if (pdd!.isNotEmpty) {
      String redirectUri = pdd;
      var parsedUrl = Uri.parse(redirectUri);
      if (await urlLauncher.canLaunchUrl(parsedUrl)) {
        await urlLauncher.launchUrl(parsedUrl,
            mode: LaunchMode.externalApplication);
      }
    } else {
      return;
    }
  }

  Future showVisitToBaseDialog(BuildContext buildContext) {
    return showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        bool isButtonEnabled = true;
        return StatefulBuilder(builder: (context, setState) {
          return PopScope(
            onPopInvoked: (didPop) => false,
            child: CustomDialogBoxWidget(
              image: AppAsset.lead_warning,
              title: context.collectionCommonLocalization.visitToBaseTitle,
              subTitle: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(children: [
                    TextSpan(
                        text: context
                            .collectionCommonLocalization.visitToBaseSubtitle,
                        style: AppFonts.georamaRegular14)
                  ])),
              primaryButtonTitle: context.allocatedAccountLocalization.noText,
              onPrimaryButtonClick: () {
                Navigator.pop(context);
                tabIndexOnChanged = 0;
                _currentPageNotifier.value = 0;
                collectionGlobalNavigatorKey.currentState?.pop();
                _tabController.animateTo(0);
              },
              secondaryButtonTitle:
                  context.allocatedAccountLocalization.yesText,
              onSecondaryButtonClick: isButtonEnabled
                  ? () {
                      setState(() {
                        isButtonEnabled = false;
                      });
                      buildContext
                          .read<CollectionDashboardBloc>()
                          .add(VisitToBaseUploadEvent(callbackFunction: () {
                        Navigator.pop(context);
                      }));
                    }
                  : null,
              isCloseButtonVisible: true,
              onCloseButtonClick: () {
                Navigator.pop(context);
              },
            ),
          );
        });
      },
      barrierDismissible: false,
    );
  }

  Future showVisitToBaseStatusDialog(
      {required BuildContext buildContext, bool isSuccess = false}) {
    return showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return PopScope(
          onPopInvoked: (didPop) => false,
          child: CustomDialogBoxWidget(
            image: isSuccess
                ? AppAsset.document_success
                : AppAsset.document_failed,
            title: isSuccess
                ? context.collectionCommonLocalization.visitToBaseSuccess
                : context.collectionCommonLocalization.visitToBaseFailure,
            subTitle: !isSuccess
                ? RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(children: [
                      TextSpan(
                          text: context.collectionCommonLocalization.tryAgain,
                          style: AppFonts.georamaRegular14)
                    ]))
                : null,
            primaryButtonTitle: context.allocatedAccountLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              tabIndexOnChanged = 0;
              _currentPageNotifier.value = 0;
              collectionGlobalNavigatorKey.currentState?.pop();
              _tabController.animateTo(0);
            },
          ),
        );
      },
      barrierDismissible: false,
    );
  }
}
