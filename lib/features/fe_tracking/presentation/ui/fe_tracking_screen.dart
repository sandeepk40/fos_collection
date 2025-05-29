import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/widget_to_bitmap_descriptor.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../domain/entities/fe_tracking_entity.dart";
import "../../fe_tracking_constants.dart";
import "../bloc/fe_tracking_bloc.dart";
import "../bloc/fe_tracking_event.dart";
import "../bloc/fe_tracking_state.dart";
import "components/fe_circular_marker_text_widget.dart";
import "components/fe_tracking_bottom_sheet.dart";

class FETrackingScreen extends StatelessWidget {
  const FETrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FETrackingBloc(),
      child: FETrackingView(),
    );
  }
}

class FETrackingView extends StatefulWidget {
  const FETrackingView({super.key});

  @override
  State<FETrackingView> createState() => _FETrackingViewState();
}

class _FETrackingViewState extends State<FETrackingView> {
  late GoogleMapController mapController;
  Set<Marker> _markers = {};

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  @override
  void initState() {
    super.initState();
    context.read<FETrackingBloc>().add(FETrackingInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FETrackingBloc, FETrackingState>(
      listener: (context, state) {
        if (state.status == FETrackingStatus.success) {
          _createMarkers(state);
        }
      },
      builder: (context, state) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: context.getColor(AppColor.primary_background_white),
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.collectionCommonLocalization.feDetailText,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.helpdeskText,
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(
                                 settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                                builder: (context) {
                            return RaiseATicketScreen();
                          }));
                        }
                    }
                  }),
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel:
                    context.collectionCommonLocalization.backButtonLabelText,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: state.status == FETrackingStatus.loading
              ? Container(
                  color: Colors.transparent,
                  child: Center(
                    child: ImageViewWidget(
                      asset: AppAsset.circular_loader,
                      height: Constants.kSize60,
                      width: Constants.kSize60,
                    ),
                  ),
                )
              : Stack(
                  children: [
                    GoogleMap(
                      compassEnabled: false,
                      onMapCreated: _onMapCreated,
                      markers: _markers,
                      onTap: (latLng) {},
                      initialCameraPosition: CameraPosition(
                          target: state.currentLocation ?? LatLng(0, 0),
                          zoom: FETrackingConstants.mapZoomValue),
                      myLocationButtonEnabled: false,
                    ),
                    if (state.status == FETrackingStatus.updateBottomSheet)
                      FETrackingBottomSheet(
                        isSwipeUp: state.isSwipeUp,
                        selectedTrackingEntity: state.selectedTrackingEntity,
                        onTapCallIcon: (number) async {
                          await _openPhoneDialer(number);
                        },
                      )
                  ],
                ),
        );
      },
    );
  }

  Future<void> _openPhoneDialer(String number) async {
    var parsedUrl = Uri.parse(kPhoneCallAction + number);
    await launchUrl(parsedUrl);
  }

  Future<void> _createMarkers(FETrackingState state) async {
    _markers.clear();
    if (state.currentLocation != null) {
      await Future.forEach<FETrackingEntity>(
          state.trackingDataEntity?.trackingEntity?.toList() ?? [],
          (element) async {
        if (element.latitude != null &&
            element.latitude?.isNotEmpty == true &&
            element.longitude != null &&
            element.longitude?.isNotEmpty == true) {
          await _createMarker(
              userId: element.empCode ?? "",
              name: CommonUtils.getInitials(element.name ?? ""),
              latLng: LatLng(
                double.tryParse(element.latitude ?? "0") ?? 0.0,
                double.tryParse(element.longitude ?? "0") ?? 0.0,
              ));
        }
      });
      if (context.mounted) {
        context.read<FETrackingBloc>().add(OnFETrackingAddMarkerOnMapEvent());
      }
    }
  }

  Future<void> _createMarker({
    required LatLng latLng,
    required String name,
    required String userId,
    double size = Constants.kSize500,
  }) async {
    final widget = await FECircularMarkerTextWidget(
      name: name,
    ).toBitmapDescriptor(
        logicalSize: Size(size, size), waitToRender: Duration());
    _markers.add(
      Marker(
        markerId: MarkerId(latLng.toString()),
        position: latLng,
        icon: widget,
        infoWindow: InfoWindow(),
        onTap: () {
          context.read<FETrackingBloc>().add(
                OnFETrackingMarkerTapEvent(userId: userId),
              );
        },
      ),
    );
  }
}
