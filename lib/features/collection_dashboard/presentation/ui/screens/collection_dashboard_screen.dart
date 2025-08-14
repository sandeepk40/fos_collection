import "dart:core";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/collection_business_route/page_route_entity.dart";
import "../../../../../core/utils/user_session_info.dart";
import "../../../../common/user/user_info_imports.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "collection_bottom_navigation.dart";
import "package:dynatrace_flutter_plugin/dynatrace_flutter_plugin.dart" as dt;

class CollectionDashboard extends StatefulWidget {
  final int? appBuildNumber;
  final String userName;
  final Function(int)? onCollectionToggleCallback;
  final void Function({required PageRouteEntity pageRoute})? routeBack;
  final Function onLogout;
  final UserRole? userRole;

  const CollectionDashboard(
      {Key? key,
      this.appBuildNumber,
      this.userName = "",
      this.routeBack,
      this.onCollectionToggleCallback,
      this.userRole,
      required this.onLogout})
      : super(key: key);

  @override
  State<CollectionDashboard> createState() => _CollectionDashboardState();
}

class _CollectionDashboardState extends State<CollectionDashboard> {
  @override
  void initState() {
    startDynatrace();
    super.initState();
  }

  Future<void> startDynatrace() async {
    await dt.Dynatrace().startWithoutWidget();
  }

  void updateAppInfo() {
    databaseSchemaVersion = widget.appBuildNumber!;
    UserSessionInfo().loggedInUserName = widget.userName;
    UserSessionInfo().loggedInUserRole = widget.userRole;
  }

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return CollectionDashboardWidget(
        childWidget: BlocProvider(
      create: (context) =>
          CollectionDashboardBloc(urlLauncherHelper: URLLauncherHelper()),
      child: CollectionBottomNavigationView(
          routeBack: widget.routeBack,
          onLogout: () {
            widget.onLogout();
          },
          onCollectionToggleCallback: (val) {
            if (widget.onCollectionToggleCallback != null) {
              widget.onCollectionToggleCallback!(val);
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
