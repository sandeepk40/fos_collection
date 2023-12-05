import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/bottom_navigation_bar.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "home_screen.dart";

class CollectionBottomNavigationView extends StatefulWidget {
  CollectionBottomNavigationView(
      {Key? key, required this.onCollectionToggleCallback})
      : super(key: key);
  final Function(int) onCollectionToggleCallback;

  @override
  State<CollectionBottomNavigationView> createState() =>
      _CollectionBottomNavigationViewState();
}

class _CollectionBottomNavigationViewState
    extends State<CollectionBottomNavigationView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _currentPageNotifier = ValueNotifier<int>(0);
  late double screenSizeWidth;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: 5, vsync: this, initialIndex: _currentPageNotifier.value);
  }

  List<BottomNavigationBarItem> bottomList = <BottomNavigationBarItem>[
    const BottomNavigationBarItem(icon: Icon(FOSIcons.home_icon), label: kHome),
    const BottomNavigationBarItem(
        icon: Icon(FOSIcons.edit_icon), label: kPtpMom),
    const BottomNavigationBarItem(
      icon: Icon(Icons.currency_rupee),
      label: kPayment,
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.food_bank),
      label: kDeposition,
    ),
    const BottomNavigationBarItem(
      icon: Icon(FOSIcons.more_icon),
      label: kMore,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    screenSizeWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: TabBarView(
        controller: _tabController,
        physics: NeverScrollableScrollPhysics(),
        children: [
          SectionContainer(
            navigatorKey: homeNavigatorKey,
            childWidget: BlocProvider(
              create: (context) => HomeScreenBloc(),
              child: HomeScreen(onToggleButtonTapped: (value) {
                widget.onCollectionToggleCallback(value);
              }),
            ),
          ),
          SectionContainer(
            navigatorKey: dispositionNavigatorKey,
            childWidget: BlocProvider(
              create: (context) => RecordPtpBloc(),
              child: RecordPtpScreen(
                isFromLandingPage: true,
              ),
            ),
          ),
          SectionContainer(
            navigatorKey: paymentNavigatorKey,
            childWidget: BlocProvider(
              create: (context) => HomeScreenBloc(),
              child: HomeScreen(onToggleButtonTapped: (_) {}),
            ),
          ),
          SectionContainer(
            navigatorKey: depositionNavigatorKey,
            childWidget: BlocProvider(
              create: (context) => HomeScreenBloc(),
              child: HomeScreen(onToggleButtonTapped: (_) {}),
            ),
          ),
          SectionContainer(
            navigatorKey: moreNavigatorKey,
            childWidget: BlocProvider(
              create: (context) => HomeScreenBloc(),
              child: HomeScreen(onToggleButtonTapped: (_) {}),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ValueListenableBuilder(
          valueListenable: _currentPageNotifier,
          builder: (BuildContext context, int status, Widget? child) {
            return Stack(
              children: [
                BottomTabBar(
                  selectedItemColour: AppColors.primaryRed,
                  bottomListItems: bottomList,
                  selectedIndex: _currentPageNotifier.value,
                  onTapped: (index) {
                    if (index == 1) {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(builder: (context) {
                        return BlocProvider(
                          create: (context) => RecordPtpBloc(),
                          child: RecordPtpScreen(
                            isFromLandingPage: true,
                          ),
                        );
                      }));
                    } else {
                      _currentPageNotifier.value = index;
                      _tabController.animateTo(index);
                    }
                  },
                ),
                Positioned(
                  top: 0,
                  left:
                      screenSizeWidth / 5 * (_currentPageNotifier.value + 0.5) -
                          screenSizeWidth / 20,
                  child: Center(
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.primaryRed,
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(Constants.kSize10),
                              bottomRight: Radius.circular(Constants.kSize10))),
                      width: screenSizeWidth / (bottomList.length * 2),
                      height: Constants.kSize4,
                    ),
                  ),
                ),
              ],
            );
          }),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
