import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import 'package:fos_collection/features/common/locate_map/presentation/bloc/locate_on_map_bloc.dart';
import "package:google_maps_flutter/google_maps_flutter.dart";
import '../../../../../core/extensions/collection_localization_extension.dart';
import '../../../add_address/add_address_widget_keys.dart';
import "../../locate_on_map_widget_keys.dart";
import 'locate_on_map_screen_actions.dart';

class LocateOnMapScreen extends StatelessWidget {
  const LocateOnMapScreen({
    Key? key,
    this.locateOnMapScreenActions,
    this.latitude,
    this.longitude,
  });

  final LocateOnMapScreenActions? locateOnMapScreenActions;
  final double? latitude;
  final double? longitude;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocateOnMapBloc()
        ..add(UpdateLocationOnMap(latitude: latitude, longitude: longitude)),
      child: LocateOnMapView(
        locateOnMapScreenActions:
            locateOnMapScreenActions ?? LocateOnMapScreenActions(),
      ),
    );
  }
}

class LocateOnMapView extends StatefulWidget {
  const LocateOnMapView({Key? key, this.locateOnMapScreenActions});

  final LocateOnMapScreenActions? locateOnMapScreenActions;

  @override
  State<LocateOnMapView> createState() => _LocateOnMapViewState();
}

class _LocateOnMapViewState extends State<LocateOnMapView> {
  late GoogleMapController mapController;
  Set<Marker> _markers = {};

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  void _onMapTapped(LatLng latLng, BuildContext context) {
    _markers.clear();
    BlocProvider.of<LocateOnMapBloc>(context).add(UpdateLocationOnMap(
        latitude: latLng.latitude, longitude: latLng.longitude));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: LocateOnMapWidgetKeys.scaffold,
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            context.dispositionAndDepositionLocalization.locateAddress,
            style: AppFonts.georamaMedium16,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingIcon: IconButton(
            key: LocateOnMapWidgetKeys.backButton,
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: Colors.black,
            ),
            onPressed: () {
              widget.locateOnMapScreenActions?.onBackButtonTap();
            },
          ),
          trailingIcons: []),
      body: BlocConsumer<LocateOnMapBloc, LocateOnMapDataState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Stack(
            children: [
              if (state.locateOnMapStatus == LocateOnMapStatus.success) ...[
                Column(
                  children: [
                    Expanded(
                      child: GoogleMap(
                        key: LocateOnMapWidgetKeys.googleMap,
                        onMapCreated: _onMapCreated,
                        onTap: (latLng) {
                          _onMapTapped(latLng, context);
                        },
                        markers: _markers
                          ..add(
                            Marker(
                                markerId: MarkerId(state.latLng.toString()),
                                position: state.latLng ?? LatLng(0, 0)),
                          ),
                        initialCameraPosition: CameraPosition(
                            target: state.latLng ?? LatLng(0, 0), zoom: 17.0),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.primaryWhite,
                        borderRadius: BorderRadius.circular(Constants.kSize10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: Constants.kSize10,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(
                          Constants.kPadding20,
                        ),
                        child: FilledButtonWidget(
                          onButtonPress: () async {
                            widget.locateOnMapScreenActions
                                ?.onConfirmTap(state.locateMapAddress);
                          },
                          title: context
                              .dispositionAndDepositionLocalization.confirmText,
                        ),
                      ),
                    )
                  ],
                ),
              ],
              if (state.locateOnMapStatus == LocateOnMapStatus.showloader) ...[
                Container(
                  key: LocateOnMapWidgetKeys.loader,
                  color: Colors.transparent,
                  child: Center(
                    child: ImageViewWidget(
                      asset: AppAsset.circular_loader,
                      height: Constants.kSize60,
                      width: Constants.kSize60,
                    ),
                  ),
                )
              ],
            ],
          );
        },
      ),
    );
  }
}
