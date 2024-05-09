import "package:fos_collection/features/common/locate_map/domain/entities/locate_map_address.dart";
import "package:fos_collection/features/common/locate_map/presentation/ui/locate_on_map_screen_actions.dart";
import "package:geocoding/geocoding.dart";
import "package:mocktail/mocktail.dart";

class MockLocateOnMapScreenActions extends Mock
    implements LocateOnMapScreenActions {
  @override
  Future<void> onBackButtonTap() async {}

  @override
  Future<void> onConfirmTap(LocateMapAddress? locateMapAddress) async {}
}

class MockGeocoding extends Mock implements GeocodingPlatform {
  @override
  Future<List<Placemark>> placemarkFromCoordinates(
      double latitude, double longitude) {
    return Future.value([
      Placemark(
          name: "Address",
          administrativeArea: "Haryana",
          subAdministrativeArea: "YamunaNagar",
          postalCode: "135002",
          street: "123",
          subLocality: "test",
          locality: "testing")
    ]);
  }
}
