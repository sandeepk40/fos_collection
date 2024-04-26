import '../../../../../core/constants/app_constants.dart';
import "../../domain/entities/locate_map_address.dart";

class LocateOnMapScreenActions {
  LocateOnMapScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onConfirmTap(LocateMapAddress? locateMapAddress) async {
    collectionGlobalNavigatorKey.currentState?.pop(locateMapAddress);
  }
}
