import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "components/srp_item_bottom_sheet.dart";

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
  int _polylineIdCounter = 1;

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: GoogleMap(
              trafficEnabled: true,
              onMapCreated: _onMapCreated,
              /*markers: _markers
              ..add(
                Marker(
                    markerId: MarkerId(state.latLng.toString()),
                    position: state.latLng ?? LatLng(0, 0)),
              ),*/
              initialCameraPosition:
                  CameraPosition(target: LatLng(0, 0), zoom: 6.0),
              polylines: Set<Polyline>.of(_mapPolylines.values),
            ),
          ),
          Expanded(
              child: SRPItemBottomSheet(
            selectedSrpIndex: 3,
          )),
        ],
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _add();
  }

  void _add() {
    final String polylineIdVal = 'polyline_id_$_polylineIdCounter';
    _polylineIdCounter++;
    final PolylineId polylineId = PolylineId(polylineIdVal);

    final Polyline polyline = Polyline(
      polylineId: polylineId,
      consumeTapEvents: true,
      color: Colors.blue,
      width: 8,
      points: _createPoints(),
    );
    _mapPolylines[polylineId] = polyline;
  }

  List<LatLng> _createPoints() {
    final List<LatLng> points = <LatLng>[];
    points.add(LatLng(1.875249, 0.845140));
    points.add(LatLng(4.851221, 1.715736));
    points.add(LatLng(8.196142, 2.094979));
    points.add(LatLng(12.196142, 3.094979));
    points.add(LatLng(16.196142, 4.094979));
    points.add(LatLng(20.196142, 5.094979));
    return points;
  }
}
