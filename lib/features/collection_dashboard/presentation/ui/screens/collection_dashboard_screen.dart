import "dart:core";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_constants.dart";
import '../../bloc/collection_dashboard_bloc.dart';
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../bloc/collection_dashboard_bloc.dart";
import "collection_bottom_navigation.dart";

class CollectionDashboard extends StatelessWidget {
  final int? appBuildNumber;
  final Function(int) onCollectionToggleCallback;

  const CollectionDashboard(
      {Key? key,
      this.appBuildNumber,
      required this.onCollectionToggleCallback,
      required Null Function(dynamic int) onPressBusiness})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber!;
  }

  @override
  Widget build(BuildContext context) {
    updateAppInfo();
    return SectionContainer(
        navigatorKey: collectionGlobalNavigatorKey,
        childWidget: BlocProvider(
          create: (context) => CollectionDashboardBloc(),
          child: BlocProvider(
            create: (context) =>
                CollectionDashboardBloc()..add(StartAccountSyncEvent()),
            child: CollectionBottomNavigationView(
                onCollectionToggleCallback: onCollectionToggleCallback),
          ),
        ));
  }
}
