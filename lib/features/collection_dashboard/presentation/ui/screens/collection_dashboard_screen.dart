import "dart:core";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/user_info_singleton.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "collection_bottom_navigation.dart";

class CollectionDashboard extends StatelessWidget {
  final int? appBuildNumber;
  final String userName;
  final Function(int)? onCollectionToggleCallback;
  final Function onLogout;

  const CollectionDashboard(
      {Key? key,
      this.appBuildNumber,
      this.userName = "",
      this.onCollectionToggleCallback,
      required this.onLogout})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber!;
    UserInfoSingleTon().loggedInUserName = userName;
  }

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return CollectionDashboardWidget(
        childWidget: BlocProvider(
      create: (context) => CollectionDashboardBloc(),
      child: CollectionBottomNavigationView(onLogout: () {
        onLogout();
      }, onCollectionToggleCallback: (val) {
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
