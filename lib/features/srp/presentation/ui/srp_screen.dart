import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:widget_to_marker/widget_to_marker.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "components/srp_item_bottom_sheet.dart";
import "components/text_on_marker_widget.dart";

class SRPScreen extends StatelessWidget {
  const SRPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SRPScreenView();
  }
}

class SRPScreenView extends StatefulWidget {
  const SRPScreenView({super.key});

  @override
  State<SRPScreenView> createState() => _SRPScreenViewState();
}

class _SRPScreenViewState extends State<SRPScreenView> {
  late GoogleMapController mapController;
  Map<PolylineId, Polyline> _mapPolylines = {};
  Map<PolygonId, Polygon> _mapPolygons = {};
  int _polylineIdCounter = 1;
  Set<Marker> _markers = {};
  var latLng = LatLng(23.055645, 72.596605);

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  var destinations = [
    Destination(
        LatLng(23.03762419671026, 72.59305626873837), "Dariyapur Darwaja"),
    Destination(LatLng(23.044961495704094, 72.57013786688204), "Ashram Road"),
    Destination(
        LatLng(23.03636755805894, 72.54662590921163), "Gujarat University"),
    Destination(
        LatLng(23.02004844135189, 72.52939559571634), "Shivranjani Cross Road"),
    Destination(
        LatLng(23.0273316623769, 72.50848735863431), "Iskon Cross Road"),
    Destination(LatLng(23.014456551591405, 72.56507423989156), "Paldi"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          "${context.allocatedAccountLocalization.srpTitle} (9)",
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.raiseATicketText,
              ],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    collectionGlobalNavigatorKey.currentState
                        ?.push(MaterialPageRoute(builder: (context) {
                      return RaiseATicketScreen();
                    }));
                }
              }),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kBackButtonLabel,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Stack(
        //crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GoogleMap(
            compassEnabled: false,
            myLocationEnabled: true,
            trafficEnabled: true,
            onMapCreated: _onMapCreated,
            markers: _markers,
            initialCameraPosition: CameraPosition(target: latLng, zoom: 12.0),
            polylines: Set<Polyline>.of(_mapPolylines.values),
          ),
          SRPItemBottomSheet(
            selectedSrpIndex: 3,
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getShortestPathLatLng();
    _add();
  }

  Future<void> _add() async {
    final String polylineIdVal = "polyline_id_$_polylineIdCounter";
    _polylineIdCounter++;
    final PolylineId polylineId = PolylineId(polylineIdVal);

    final Polyline polyline = Polyline(
      polylineId: polylineId,
      consumeTapEvents: true,
      color: Colors.blue,
      width: 8,
      points: destinations.map((e) => e.latLng).toList(),
    );

    final PolygonId polygonId = PolygonId(polylineIdVal);
    final Polygon polygon = Polygon(
        polygonId: polygonId,
        points: destinations.map((e) => e.latLng).toList(),
        fillColor: Colors.blue);
    _mapPolygons[polygonId] = polygon;
    _mapPolylines[polylineId] = polyline;
    _markers.clear();
    await createMarkers();
  }

  Future<void> createMarkers() async {
    destinations.asMap().forEach((index, element) async {
      debugPrint("$index");
      final double value = index == 0 ? 900 : 500;
      final widget = await TextOnMarkerWidget(count: index).toBitmapDescriptor(
          logicalSize: Size(value, value),
          waitToRender: Duration(milliseconds: 200));
      _markers.add(
        Marker(
          markerId: MarkerId(element.latLng.toString()),
          position: element.latLng,
          infoWindow: InfoWindow(title: element.name),
          icon: widget,
        ),
      );
      if (destinations.length == _markers.length) {
        setState(() {});
      }
    });
  }

  void _getShortestPathLatLng() {
    for (var element in destinations) {
      final distance = Geolocator.distanceBetween(latLng.latitude,
          latLng.longitude, element.latLng.latitude, element.latLng.longitude);
      element.distance = distance;
    }
    destinations.sort((a, b) {
      return a.distance.compareTo(b.distance);
    });
    destinations.insert(0, Destination(latLng, "Current Location"));
  }
}

class Destination {
  LatLng latLng;
  String name;
  double distance;

  Destination(this.latLng, this.name, {this.distance = 0});
}
