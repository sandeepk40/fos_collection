import "dart:core";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "../../bloc/home/home_screen_bloc.dart";
import "collection_bottom_navigation.dart";

class CollectionDashboard extends StatelessWidget {
  final int? appBuildNumber;
  final String userName;
  final Function(int)? onCollectionToggleCallback;

  const CollectionDashboard(
      {Key? key,
      this.appBuildNumber,
      this.userName = "",
      this.onCollectionToggleCallback})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber!;
    loggedInUserName = userName;
  }

  /*@override
  Widget build(BuildContext context) {
    updateAppInfo();
    return CollectionDashboardWidget(
        childWidget: BlocProvider(
      create: (context) => CollectionDashboardBloc(),
      child: CollectionBottomNavigationView(
          onCollectionToggleCallback: (val){
            if(onCollectionToggleCallback != null){
              onCollectionToggleCallback!(val) ;
            }
          }),
    ));
  }*/

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return CollectionDashboardWidget(
        childWidget: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeScreenBloc()),
        BlocProvider(create: (_) => CollectionDashboardBloc()),
      ],
      child: CollectionBottomNavigationView(onCollectionToggleCallback: (val) {
        if (onCollectionToggleCallback != null) {
          onCollectionToggleCallback!(val);
        }
      }),
    ));
  }
}

class CollectionDashboardWidget extends StatelessWidget {
  const CollectionDashboardWidget({required this.childWidget, Key? key})
      : super(key: key);
  final Widget childWidget;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
        navigatorKey: collectionGlobalNavigatorKey, childWidget: childWidget);
  }
}
