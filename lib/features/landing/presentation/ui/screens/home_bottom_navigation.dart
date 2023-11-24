import "dart:core";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/landing/presentation/bloc/landing/landing_page_bloc.dart";
import "package:fos_collection/features/landing/presentation/ui/screens/home.dart";
import 'package:fos_collection/core/components/bottom_navigation_bar.dart';
import "package:fos_collection/features/ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/record_ptp_mom_screen.dart";

import "../../bloc/home/home_screen_bloc.dart";

class HomeScreen extends StatefulWidget {

  final int appBuildNumber;

  const HomeScreen({Key? key, required this.appBuildNumber}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    updateAppInfo();
  }

  void updateAppInfo() {
    databaseSchemaVersion = widget.appBuildNumber;
  }

  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = <Widget>[
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
  ];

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
    return BlocConsumer<LandingPageBloc, LandingPageState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            // appBar: CustomAppBar("Home Page", iconData, iconButton),
            body: Center(
              child: _widgetOptions.elementAt(state.tabIndex),
            ),
            bottomNavigationBar: Stack(
              children: [
                BottomTabBar(
                  selectedItemColour: AppColors.primaryRed,
                  bottomListItems: bottomList,
                  selectedIndex: state.tabIndex,
                  onTapped: (index) {
                    if(index == 1){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                            return BlocProvider(
                              create: (context) => RecordPtpMomBloc(),
                              child: RecordPtpMomScreen(
                                isFromLandingPage: true,
                              ),
                            );
                          }));
                    }else{
                      _selectedIndex = index;
                      BlocProvider.of<LandingPageBloc>(context)
                          .add(TabChange(tabIndex: index));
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
                              bottomLeft: Radius.circular(Constants.kSize10),
                              bottomRight: Radius.circular(Constants.kSize10))),
                      width: MediaQuery.of(context).size.width /
                          (_widgetOptions.length * 2),
                      height: Constants.kSize4,
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
