import "dart:core";

import "package:flutter/material.dart";
import "../../../../../core/components/section_container.dart";
import "../../../../../core/constants/app_constants.dart";
import "collection_bottom_navigation.dart";

class CollectionDashboard extends StatelessWidget {
  final int? appBuildNumber;
  final Function(int) onCollectionToggleCallback;
  const CollectionDashboard(
      {Key? key, this.appBuildNumber, required this.onCollectionToggleCallback})
      : super(key: key);

  void updateAppInfo() {
    databaseSchemaVersion = appBuildNumber!;
  }

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
        navigatorKey: collectionGlobalNavigatorKey,
        childWidget: CollectionBottomNavigationView(
            onCollectionToggleCallback: onCollectionToggleCallback));
  }
}
