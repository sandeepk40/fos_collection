import "dart:core";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "package:fos_collection/features/landing/presentation/bloc/landing/landing_page_bloc.dart";
import "package:fos_collection/features/landing/presentation/ui/screens/home.dart";
import "package:fos_collection/features/landing/presentation/ui/widgets/bottom_navigation_bar.dart";

import "../../bloc/home/home_screen_bloc.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<Widget> _widgetOptions = <Widget>[
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    BlocProvider(
      create: (context) => HomeScreenBloc(),
      child: Home(),
    ),
    Home(),
    AllocatedAccountsPage(),
    Home(),
  ];

  List<BottomNavigationBarItem> bottomList = <BottomNavigationBarItem>[
    const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    const BottomNavigationBarItem(
        icon: Icon(Icons.edit_note), label: "PTP/MOM"),
    const BottomNavigationBarItem(
      icon: Icon(Icons.currency_rupee),
      label: "Payment",
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.food_bank),
      label: "Deposition",
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.more),
      label: "More",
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
            bottomNavigationBar: BottomTabBar(
              bottomListItems: bottomList,
              selectedIndex: state.tabIndex,
              onTapped: (index) {
                BlocProvider.of<LandingPageBloc>(context)
                    .add(TabChange(tabIndex: index));
              },
            ),
            // floatingActionButton: FloatingActionButton(
            //   shape: const CircleBorder(),
            //   child: const Icon(Icons.add),
            //   onPressed: () {
            //     _onTapped(2);
            //   },
            // ),
            // floatingActionButtonLocation:
            //     FloatingActionButtonLocation.miniCenterDocked,
          );
        });
  }
}
