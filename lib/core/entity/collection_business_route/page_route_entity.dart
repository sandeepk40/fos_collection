import "address_vertification_route_entity.dart";

class PageRouteEntity {
  late String pageName;
  late AddressVertificationRouteEntity? addressVertificationRouteEntity;
  PageRouteEntity(
      {required this.pageName, this.addressVertificationRouteEntity});
}
