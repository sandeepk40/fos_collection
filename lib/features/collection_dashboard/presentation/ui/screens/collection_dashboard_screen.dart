import "dart:core";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import '../../bloc/collection_dashboard_bloc.dart';
import "../../../../../core/components/bottom_navigation_bar.dart";
import "../../../../record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "home_screen.dart";

class CollectionDashboard extends StatelessWidget {
  final int appBuildNumber;
  final Function(int) onPressBusiness;

  const CollectionDashboard(
      {Key? key, required this.appBuildNumber, required this.onPressBusiness})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber;
  }

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return BlocProvider(
      create: (context) =>
          CollectionDashboardBloc()..add(StartAccountSyncEvent()),
      child: CollectionDashboardScreen(onPressBusiness: onPressBusiness),
    );
  }
}

class CollectionDashboardScreen extends StatefulWidget {
  final Function(int) onPressBusiness;

  const CollectionDashboardScreen({Key? key, required this.onPressBusiness})
      : super(key: key);

  @override
  State<CollectionDashboardScreen> createState() =>
      _CollectionDashboardScreenState();
}

class _CollectionDashboardScreenState extends State<CollectionDashboardScreen> {
  late List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();
    context.read<CollectionDashboardBloc>().add(TabChangeEvent(tabIndex: 0));
    _widgetOptions = <Widget>[
      BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreen(onPressBusiness: widget.onPressBusiness),
      ),
      BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreen(onPressBusiness: widget.onPressBusiness),
      ),
      BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreen(onPressBusiness: widget.onPressBusiness),
      ),
      BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreen(onPressBusiness: widget.onPressBusiness),
      ),
      BlocProvider(
        create: (context) => HomeScreenBloc(),
        child: HomeScreen(onPressBusiness: widget.onPressBusiness),
      ),
    ];
  }

  int _selectedIndex = 0;

  List<BottomNavigationBarItem> bottomList = <BottomNavigationBarItem>[
    BottomNavigationBarItem(
        icon: Column(
          children: [
            Icon(FOSIcons.home_icon),
            SizedBox(
              height: Constants.kSize8,
            )
          ],
        ),
        label: kHome),
    BottomNavigationBarItem(
        icon: Column(
          children: [
            Icon(FOSIcons.edit_icon),
            SizedBox(
              height: Constants.kSize8,
            )
          ],
        ),
        label: kPtpMom),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          Icon(Icons.currency_rupee),
          SizedBox(
            height: Constants.kSize8,
          )
        ],
      ),
      label: kPayment,
    ),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          Icon(Icons.food_bank),
          SizedBox(
            height: Constants.kSize8,
          )
        ],
      ),
      label: kDeposition,
    ),
    BottomNavigationBarItem(
      icon: Column(
        children: [
          Icon(FOSIcons.more_icon),
          SizedBox(
            height: Constants.kSize8,
          )
        ],
      ),
      label: kMore,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    //TODO - Remove MaterialApp look alternate option. This is temp solution
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocConsumer<CollectionDashboardBloc, CollectionDashboardDataState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Stack(
            children: [
              Scaffold(
                body: Center(
                  child: _widgetOptions.elementAt(state.tabIndex),
                ),
                bottomNavigationBar: Stack(
                  children: [
                    BottomTabBar(
                      selectedItemColour:
                          context.getColor(AppColor.primary_red),
                      unSelectedItemColour:
                          context.getColor(AppColor.primary_dark_grey),
                      bottomListItems: bottomList,
                      selectedIndex: state.tabIndex,
                      onTapped: (index) {
                        if (!state.isOffline! &&
                            index == 3) {
                          return;
                        }
                        if (index == 1) {
                          Navigator.pushReplacement(context,
                              MaterialPageRoute(builder: (context) {
                            return BlocProvider(
                              create: (context) => RecordPtpBloc(),
                              child: RecordPtpScreen(
                                isFromLandingPage: true,
                              ),
                            );
                          }));
                        } else {
                          _selectedIndex = index;
                          BlocProvider.of<CollectionDashboardBloc>(context)
                              .add(TabChangeEvent(tabIndex: index));
                        }
                      },
                    ),
                    Positioned(
                      top: 0,
                      left: MediaQuery.of(context).size.width /
                              5 *
                              (_selectedIndex + 0.5) -
                          MediaQuery.of(context).size.width / 20,
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                              color: AppColors.primaryRed,
                              borderRadius: BorderRadius.only(
                                  bottomLeft:
                                      Radius.circular(Constants.kSize10),
                                  bottomRight:
                                      Radius.circular(Constants.kSize10))),
                          width: MediaQuery.of(context).size.width /
                              (_widgetOptions.length * 2),
                          height: Constants.kSize4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.status == CollectionDashboardStatus.loading) ...[
                CustomLoadingIndicator()
              ],
            ],
          );
        },
      ),
    );
  }
}
