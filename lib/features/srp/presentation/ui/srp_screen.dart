import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:widget_to_marker/widget_to_marker.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/srp_bloc.dart";
import "components/srp_item_bottom_sheet.dart";
import "components/text_on_marker_widget.dart";

class SRPScreen extends StatelessWidget {
  const SRPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => SrpBloc(),
        child: SRPScreenView(),
      ),
    );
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
  Set<Marker> _markers = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<SrpBloc>().add(SRPInitialEvent());
  }

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SrpBloc, SrpState>(
      listener: (context, state) {
        // TODO: implement listener
        if (state.status == SRPStatus.success) {
          context.read<SrpBloc>().add(const GetShortestPathEvent());
        } else if (state.status == SRPStatus.receivedShortestPath) {
          _drawShortestPath(state);
        }
      },
      builder: (context, state) {
        return state.status == SRPStatus.loading
            ? const CustomLoadingIndicator()
            : Scaffold(
                backgroundColor:
                    context.getColor(AppColor.primary_background_white),
                appBar: AppBarFullScreenWidget(
                  titleWidget: Text(
                    "${context.allocatedAccountLocalization.srpTitle} (${state.srpDataEntity?.srpDetailsEntity?.map((e) => e.srpAccountsListEntity).toList().length ?? 0})",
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
                      semanticLabel:
                          AllocatedAccountsConstants.kBackButtonLabel,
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
                      trafficEnabled: true,
                      onMapCreated: _onMapCreated,
                      markers: _markers,
                      initialCameraPosition: CameraPosition(
                          target: state.currentLocation ?? LatLng(0, 0),
                          zoom: Constants.kSize12),
                      polylines: Set<Polyline>.of(_mapPolylines.values),
                    ),
                    SRPItemBottomSheet(
                      selectedSrpIndex: 3,
                      srpAccountsListEntity: state.srpDataEntity
                              ?.srpDetailsEntity?.first.srpAccountsListEntity ??
                          [],
                    ),
                  ],
                ),
              );
      },
    );
  }

  Future<void> _drawShortestPath(SrpState state) async {
    if (state.currentLocation == null) return;
    final String polylineIdVal = "polyline_id";
    final locations =
        state.srpDataEntity?.srpDetailsEntity?.map((e) => e.latLng!).toList() ??
            [];
    locations.insert(0, state.currentLocation!);
    final PolylineId polylineId = PolylineId(polylineIdVal);
    final Polyline polyline = Polyline(
      polylineId: polylineId,
      consumeTapEvents: true,
      color: Colors.blue,
      width: Constants.kSize8.toInt(),
      points: locations,
    );

    _mapPolylines[polylineId] = polyline;
    _markers.clear();
    await createMarkers(state);
  }

  Future<void> createMarkers(SrpState state) async {
    if (state.currentLocation != null) {
      await _createMarker(
          latLng: state.currentLocation!, startIndex: 0, size: 900);
      state.srpDataEntity?.srpDetailsEntity
          ?.asMap()
          .forEach((index, element) async {
        final lastIndex = (element.srpAccountsListEntity?.length ?? 0) > 1
            ? element.srpAccountsListEntity?.length
            : null;
        await _createMarker(
            latLng: element.latLng!,
            startIndex: index + 1,
            lastIndex: lastIndex != null ? index + lastIndex : lastIndex);
        if (state.srpDataEntity?.srpDetailsEntity?.length == _markers.length) {
          setState(() {});
        }
      });
    }
  }

  Future<void> _createMarker({
    required LatLng latLng,
    required int startIndex,
    int? lastIndex,
    double size = Constants.kSize500,
  }) async {
    final widget = await TextOnMarkerWidget(
      startIndex: startIndex,
      lastIndex: lastIndex,
    ).toBitmapDescriptor(
        logicalSize: Size(size, size), waitToRender: Duration());
    _markers.add(Marker(
        markerId: MarkerId(latLng.toString()),
        position: latLng,
        icon: widget,
        infoWindow: InfoWindow(),
        onTap: () {
          context.read<SrpBloc>().add(OnMarkerTapEvent(latLng: latLng));
        }));
  }
}
