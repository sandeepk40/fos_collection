import "dart:core";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../injection_container.dart";
import "../../../../allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "collection_bottom_navigation.dart";

class CollectionDashboard extends StatelessWidget {
  final int? appBuildNumber;
  final String? userName;
  final Function(int) onCollectionToggleCallback;

  const CollectionDashboard(
      {Key? key,
      this.appBuildNumber,
      this.userName,
      required this.onCollectionToggleCallback})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber!;
    loggedInUserName = userName;
  }

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return SectionContainer(
        navigatorKey: collectionGlobalNavigatorKey,
        childWidget: BlocProvider(
          create: (context) => CollectionDashboardBloc(
              outboundSyncManager: sl<OutboundSyncManager>())
            ..add(StartAccountSyncEvent()),
          child: CollectionBottomNavigationView(
              onCollectionToggleCallback: onCollectionToggleCallback),
        ));
  }
}
