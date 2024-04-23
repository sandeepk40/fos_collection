import "../../../../../core/constants/app_constants.dart";

class LocateOnMapScreenActions {
  LocateOnMapScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onConfirmTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

}