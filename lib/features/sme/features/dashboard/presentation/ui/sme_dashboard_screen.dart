import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/bottom_navigation_bar/bottom_navigation_bar_widget.dart";
import "package:dls/widgets/more_utilities/utilities_grid.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";

import "../../../../../../core/components/section_container.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../helpdesk/helpdesk/presentation/ui/helpdesk_ticket_screen.dart";
import "../../../../../hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "../../../../../hpa_search/presentation/ui/hpa_search_screen.dart";
import "tabs/sme_home_screen.dart";

class SmeCollectionDashboard extends StatefulWidget {
  const SmeCollectionDashboard({super.key, this.userName = ""});
  final String userName;
  @override
  State<SmeCollectionDashboard> createState() => _SmeCollectionDashboardState();
}

class _SmeCollectionDashboardState extends State<SmeCollectionDashboard>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _key = GlobalKey<ScaffoldState>();
  PersistentBottomSheetController? sheetController;
  late final TabController _utilitiesTabController;
  final _currentPageNotifier = ValueNotifier<int>(0);
  late double screenSizeWidth;
  int previousTabIndex = 0;
  int tabIndexOnChanged = 0;
  List<BottomNavigationBarItem> bottomList = <BottomNavigationBarItem>[];
  @override
  void initState() {
    _tabController = TabController(
        length: 3, vsync: this, initialIndex: _currentPageNotifier.value);
    _utilitiesTabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _getBottomListItems(context);
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    screenSizeWidth = MediaQuery.of(context).size.width;
    return SectionContainer(
        navigatorKey: collectionGlobalNavigatorKey,
        childWidget: Scaffold(
            key: _key,
            bottomNavigationBar: ValueListenableBuilder(
                valueListenable: _currentPageNotifier,
                builder: (BuildContext context, int status, Widget? child) {
                  return Stack(
                    children: [
                      BottomTabBarWidget(
                        selectedItemColour:
                            context.getColor(AppColor.primary_red),
                        unSelectedItemColour:
                            context.getColor(AppColor.primary_dark_grey),
                        bottomListItems: bottomList,
                        selectedIndex: _currentPageNotifier.value,
                        onTapped: (index) {
                          if (index != _currentPageNotifier.value) {
                            previousTabIndex = _currentPageNotifier.value;
                            _currentPageNotifier.value = index;
                          }
                          if (index == 2) {
                            showMoreUtilities(isOnline: false);
                          }
                          if (index != 2) {
                            sheetController?.close();
                          }
                          _tabController.animateTo(index);
                        },
                      ),
                      Positioned(
                        top: 0,
                        left: MediaQuery.of(context).size.width /
                                3 *
                                _currentPageNotifier.value +
                            MediaQuery.of(context).size.width / 8 -
                            5,
                        child: Center(
                          child: Container(
                            decoration: const BoxDecoration(
                                color: AppColors.primaryRed,
                                borderRadius: BorderRadius.only(
                                    bottomLeft:
                                        Radius.circular(Constants.kSize10),
                                    bottomRight:
                                        Radius.circular(Constants.kSize10))),
                            width: screenSizeWidth / (bottomList.length * 3),
                            height: Constants.kSize4,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
            body: TabBarView(
                controller: _tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  SectionContainer(
                    navigatorKey: homeNavigatorKey,
                    childWidget: HomeScreen(),
                  ),
                  SectionContainer(
                    navigatorKey: dispositionNavigatorKey,
                    childWidget: BlocProvider(
                      create: (context) => HpaSearchBloc(),
                      child: HpaSearchScreen(
                          navigationFrom: NavigationFrom.smePtpMomBottomTab),
                    ),
                  ),
                  Scaffold()
                ])));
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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Constants.kBorderRadius16),
          topRight: Radius.circular(Constants.kBorderRadius16),
        ),
      ),
      (context) => getBottomSheetWidget(isOnline: isOnline),
    );
    sheetController?.closed.then((value) {});
  }

  void _getBottomListItems(BuildContext context) {
    if (bottomList.isEmpty) {
      bottomList = <BottomNavigationBarItem>[
        BottomNavigationBarItem(
            icon: const Column(
              children: [
                Icon(FOSIcons.home_icon),
                SizedBox(height: Constants.kSize8)
              ],
            ),
            label: context.collectionCommonLocalization.homeBottomBarText),
        BottomNavigationBarItem(
            icon: const Column(
              children: [
                Icon(FOSIcons.bx_edit),
                SizedBox(height: Constants.kSize8)
              ],
            ),
            label: context.collectionCommonLocalization.ptpMomBottomBarText),
        BottomNavigationBarItem(
          icon: const Column(
            children: [
              Icon(FOSIcons.more_icon),
              SizedBox(height: Constants.kSize8)
            ],
          ),
          label: context.collectionCommonLocalization.moreBottomBarText,
        ),
      ];
    }
  }

  ClipRRect getBottomSheetWidget({required bool isOnline}) {
    final List<IconData> utilitiesFirstPage = [
      FOSIcons.support_agent_black,
    ];

    final List<IconData> utilitiesSecondPage = [];

    final List<String> gridFirstTitleList = [
      context.collectionCommonLocalization.helpdeskText,
    ];

    final List<String> gridSecondTitleList = [];

    final List<String> networkSensitiveMenuOptions = [
      context.collectionCommonLocalization.suggestedRoutePlan,
      context.collectionCommonLocalization.quickLink,
      pdd,
      context.collectionCommonLocalization.referToWin
    ];

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(Constants.kSize16),
        topRight: Radius.circular(Constants.kSize16),
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(Constants.kBorderOpacity01),
              blurRadius: Constants.kBorderRadius4,
              offset: const Offset(Constants.kElevation0, -Constants.kSize2),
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
                                                settings: const RouteSettings(
                                                    name: AppRouteNames
                                                        .helpDeskScreen),
                                                builder: (context) =>
                                                    const HelpDeskScreen(
                                                      isBussiness: false,
                                                    )),
                                          );
                                          break;
                                        case 1:
                                          {}
                                          break;
                                        case 2:
                                          {}
                                          break;
                                        case 3:
                                          {}
                                          break;
                                        case 4:
                                          {}
                                        case 5:
                                          {}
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
}
