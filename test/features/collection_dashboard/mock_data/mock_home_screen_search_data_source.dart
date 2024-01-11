import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen_search_actions.dart";
import "package:mocktail/mocktail.dart";

import "../../common/testable_widget_wrapper.dart";

class MockHomeScreenSearchActions extends Mock
    implements HomeScreenSearchActions {
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop();
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }

  @override
  Future<void> onPaymentButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop();
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }

  @override
  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }
}
