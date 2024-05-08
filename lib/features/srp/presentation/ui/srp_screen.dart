import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:url_launcher/url_launcher.dart";
import "package:widget_to_marker/widget_to_marker.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/srp_bloc.dart";
import "components/srp_item_bottom_sheet.dart";
import "components/text_on_marker_widget.dart";

class SRPScreen extends StatelessWidget {
  const SRPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => SrpBloc()),
          BlocProvider(create: (context) => CloudTelephonyBloc()),
        ],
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
  TimerService? timerService;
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
    return BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
      listener: (context, state) {
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          // showContactListBottomSheet(context, state.contactNumberListEntity);
        } else if (state.status == CloudTelephonyStateStatus.noDataFound) {
          context.showSnackBarView((state.message?.isNotEmpty ?? false)
              ? state.message.toString()
              : context
                  .collectionCommonLocalization.noContactDetailFoundMessage);
        } else if (state.status == CloudTelephonyStateStatus.callStarted) {
          if (timerService == null) {
            timerService = TimerService();
          }
          _showCallInProgress(
              context.allocatedAccountLocalization.callInProgressText, context);
          timerService?.startTimer(
              () =>
                  _timerCallBack(buildContext: context, callerId: state.callId),
              AllocatedAccountsConstants.kFrequencyForPeriodicCall);
        } else if (state.status == CloudTelephonyStateStatus.callNotConnected) {
          _stopTimer();
          Navigator.pop(context);
          context.showSnackBarView(state.message.toString());
        } else if (state.status == CloudTelephonyStateStatus.callCompleted) {
          _stopTimer();
          Navigator.pop(context);
          // _navigateToRecordPTP(state.hpaNumber ?? "");
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            // showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {
            // _navigateToRecordPTP(state.hpaNumber ?? "");
          }
        }
      },
      child: BlocConsumer<SrpBloc, SrpState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state.status == SRPStatus.success) {
            context.read<SrpBloc>().add(const GetShortestPathEvent());
            if (state.srpDataEntity?.srpDetailsEntity != null) {
              context.read<SrpBloc>().add(OnMarkerTapEvent(
                  latLng: state.srpDataEntity?.srpDetailsEntity?.first.latLng ??
                      LatLng(0, 0)));
            }
          } else if (state.status == SRPStatus.receivedShortestPath) {
            _drawShortestPath(state);
          }
        },
        builder: (context, state) {
          var size = MediaQuery.of(context).size;
          return state.status == SRPStatus.loading
              ? const CustomLoadingIndicator()
              : Scaffold(
                  backgroundColor:
                      context.getColor(AppColor.primary_background_white),
                  appBar: AppBarFullScreenWidget(
                    titleWidget: Text(
                      "${context.allocatedAccountLocalization.srpTitle} (${state.srpDataEntity?.srpDetailsEntity?.map((e) => e.srpAccountsListEntity?.length ?? 1).reduce((a, b) => a + b) ?? 0})",
                      style: AppFonts.georamaMedium16,
                    ),
                    centerTitle: false,
                    automaticallyImplyLeading: false,
                    trailingIcons: <Widget>[
                      kebabMenuButton(
                          key: GlobalKey(),
                          popList: [
                            context
                                .collectionCommonLocalization.raiseATicketText,
                          ],
                          onItemSelected: (onItemSelected) {
                            switch (onItemSelected) {
                              case 0:
                                collectionGlobalNavigatorKey.currentState?.push(
                                    MaterialPageRoute(builder: (context) {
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
                      Column(
                        children: [
                          Expanded(
                            child: GoogleMap(
                              compassEnabled: false,
                              trafficEnabled: true,
                              onMapCreated: _onMapCreated,
                              markers: _markers,
                              initialCameraPosition: CameraPosition(
                                  target: state.currentLocation ?? LatLng(0, 0),
                                  zoom: Constants.kSize12),
                              polylines: Set<Polyline>.of(_mapPolylines.values),
                              myLocationButtonEnabled: false,
                            ),
                          ),
                          Visibility(
                            visible: !state.isSwipeUp,
                            child: Container(
                              color: Colors.transparent,
                              height: !state.isSwipeUp
                                  ? size.height * 0.4
                                  : size.height * 0.84,
                            ),
                          ),
                        ],
                      ),
                      if (state.status == SRPStatus.updateBottomSheet &&
                          state.selectedSRPDetailsEntity != null)
                        SRPItemBottomSheet(
                          selectedSrpIndex:
                              state.selectedSRPDetailsEntity!.startIndex,
                          srpDetailsEntity: state.selectedSRPDetailsEntity!,
                          totalAccounts:
                              state.srpDataEntity?.totalAccounts ?? 0,
                          isSwipeUp: state.isSwipeUp,
                          onNavigateTap: (latLng) {
                            openMap(context, latLng.latitude, latLng.longitude);
                          },
                        ),
                    ],
                  ),
                );
        },
      ),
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
          latLng: state.currentLocation!,
          startIndex: 0,
          size: Constants.kSize900);
      state.srpDataEntity?.srpDetailsEntity?.forEach((element) async {
        await _createMarker(
            latLng: element.latLng!,
            startIndex: element.startIndex,
            endIndex: element.endIndex);
        if (state.srpDataEntity?.srpDetailsEntity?.length == _markers.length) {
          setState(() {});
        }
      });
    }
  }

  Future<void> _createMarker({
    required LatLng latLng,
    required int startIndex,
    int? endIndex,
    double size = Constants.kSize500,
  }) async {
    final widget = await TextOnMarkerWidget(
      startIndex: startIndex,
      endIndex: endIndex,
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

  void _timerCallBack({required BuildContext buildContext, String? callerId}) {
    buildContext
        .read<CloudTelephonyBloc>()
        .add(OnlineCallStatusEvent(callerId: callerId ?? ""));
  }

  void _showCallInProgress(String message, BuildContext context) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

  void _stopTimer() {
    debugPrint("timerService Allocated Account $timerService");
    timerService?.cancelTimer();
  }

  Future<void> openMap(BuildContext context, double lat, double lng) async {
    String url = "";
    String urlAppleMaps = "";
    if (Platform.isAndroid) {
      url = "$kAndroidGoogleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await launchUrl(Uri.parse(kGoogleMapsPlayStoreUrl));
      }
    } else {
      urlAppleMaps = "$kAppleMapsUrl$lat,$lng";
      url = "$kAppleGooleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else {
        await launchUrl(Uri.parse(kAppleGoolgeMapsAppStoreUrl));
      }
    }
  }
}
