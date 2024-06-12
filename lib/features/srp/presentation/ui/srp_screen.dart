import "dart:io";

import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_polyline_points/flutter_polyline_points.dart";
import "package:google_maps_directions/google_maps_directions.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../widgets/custom_dialog_box_widget.dart";
import "srp_screen_actions.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../core/components/contact_list_bottom_sheet.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/timer_service.dart";
import "../../../../core/utils/widget_to_bitmap_descriptor.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../domain/entities/srp_entity.dart";
import "../../srp_constants.dart";
import "../bloc/srp_bloc.dart";
import "components/srp_item_bottom_sheet.dart";
import "components/text_on_marker_widget.dart";

class SRPScreen extends StatelessWidget {
  SRPScreen({super.key, this.srpScreenActions});
  final SRPScreenActions? srpScreenActions;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SRPBloc()),
        BlocProvider(create: (context) => CloudTelephonyBloc()),
      ],
      child: SRPScreenView(
          srpScreenActions: srpScreenActions ?? SRPScreenActions()),
    );
  }
}

class SRPScreenView extends StatefulWidget {
  SRPScreenView({super.key, this.srpScreenActions});
  final SRPScreenActions? srpScreenActions;
  @override
  State<SRPScreenView> createState() => _SRPScreenViewState();
}

class _SRPScreenViewState extends State<SRPScreenView> {
  late GoogleMapController? mapController;
  TimerService? timerService;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    context.read<SRPBloc>().add(SRPInitialEvent());
  }

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CloudTelephonyBloc, CloudTelephonyDataState>(
      listener: (context, state) {
        if (state.status == CloudTelephonyStateStatus.contactListBottomSheet) {
          showContactListBottomSheet(context, state.contactNumberListEntity);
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
          widget.srpScreenActions?.navigateToRecordPTP(state.hpaNumber ?? "");
        } else if (state.status ==
            CloudTelephonyStateStatus.callStatusFailure) {
          _stopTimer();
          Navigator.pop(context);
          if (state.hasMultipleContactNumbers ?? false) {
            showContactListBottomSheet(context, state.contactNumberListEntity);
          } else {
            widget.srpScreenActions?.navigateToRecordPTP(state.hpaNumber ?? "");
          }
        }
      },
      child: BlocConsumer<SRPBloc, SRPState>(
        listener: (context, state) async {
          if (state.status == SRPStatus.success) {
            context.read<SRPBloc>().add(const GetShortestPathEvent());
          } else if (state.status == SRPStatus.receivedShortestPath) {
            await _createMarkers(state);
          } else if (state.status == SRPStatus.failure) {
            CommonUtils.showSnackBar(state.errorMessage, context);
          } else if (state.status == SRPStatus.timeoutFailurePopup) {
            _showTimeoutPopup();
          }
        },
        builder: (context, state) {
          var size = MediaQuery.of(context).size;
          return Scaffold(
            backgroundColor:
                context.getColor(AppColor.primary_background_white),
            appBar: AppBarFullScreenWidget(
              titleWidget: Text(
                state.srpDataEntity != null
                    ? "${context.allocatedAccountLocalization.srpTitle} (${state.srpDataEntity?.count ?? 0})"
                    : context.allocatedAccountLocalization.srpTitle,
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
                          widget.srpScreenActions?.onHelpDeskKebabMenuTap();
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
                  widget.srpScreenActions?.onBackButtonTap();
                },
              ),
            ),
            body: state.status == SRPStatus.loading
                ? const CustomLoadingIndicator()
                : state.status == SRPStatus.failure
                    ? NoDataFoundWidget()
                    : Stack(
                        children: [
                          Column(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    GoogleMap(
                                      compassEnabled: false,
                                      trafficEnabled: true,
                                      onMapCreated: _onMapCreated,
                                      markers: _markers,
                                      initialCameraPosition: CameraPosition(
                                          target: state.currentLocation ??
                                              LatLng(0, 0),
                                          zoom: Constants.kSize12),
                                      polylines: Set<Polyline>.of(
                                          state.mapPolylines.values),
                                      myLocationButtonEnabled: false,
                                    ),
                                    state.isMarkerAndPathLoading
                                        ? CustomLoadingIndicator()
                                        : IgnorePointer()
                                  ],
                                ),
                              ),
                              Visibility(
                                visible: !state.isSwipeUp &&
                                    state.selectedSRPDetailsEntity != null,
                                child: Container(
                                  color: Colors.transparent,
                                  height: !state.isSwipeUp
                                      ? size.height *
                                          SRPConstants.swipeDownHeightRatio
                                      : size.height *
                                          SRPConstants.swipeUpHeightRatio,
                                ),
                              ),
                            ],
                          ),
                          if (state.status == SRPStatus.updateBottomSheet &&
                              state.selectedSRPDetailsEntity != null)
                            SRPItemBottomSheet(
                              selectedSrpIndex:
                                  state.selectedSRPDetailsEntity!.startIndex +
                                      state.activeCardPage,
                              activePage: state.activeCardPage,
                              srpDetailsEntity: state.selectedSRPDetailsEntity!,
                              totalAccounts: state.srpDataEntity?.count ?? 0,
                              isSwipeUp: state.isSwipeUp,
                              onNavigateTap: (latLng) {
                                openMap(
                                    originLatLng:
                                        state.currentLocation ?? LatLng(0, 0),
                                    destinationLatLng: latLng);
                              },
                              onAccountCardTap: (srpAccount) {
                                widget.srpScreenActions
                                    ?.onAllocatedCardTap(srpAccount);
                              },
                            ),
                        ],
                      ),
          );
        },
      ),
    );
  }

  Future<void> _createMarkers(SRPState state) async {
    if (state.currentLocation != null) {
      _markers.clear();
      await _createMarker(
          latLng: state.currentLocation!,
          startIndex: 0,
          size: Constants.kSize900);
      await Future.forEach<SRPDetailsEntity>(
          state.srpDataEntity?.srpDetailsEntity?.toList() ?? [],
          (element) async {
        await _createMarker(
            latLng: element.latLng!,
            startIndex: element.startIndex,
            endIndex: element.endIndex);
      });
      if (mounted) context.read<SRPBloc>().add(AddMarkerOnMapEvent());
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
          context.read<SRPBloc>().add(OnMarkerTapEvent(latLng: latLng));
        }));
  }

  // Note:- Call functionality Start
  void showContactListBottomSheet(BuildContext buildContext,
      List<ContactNumberEntity> contactNumberListEntity) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kPadding16),
            topRight: Radius.circular(Constants.kPadding16)),
      ),
      context: buildContext,
      builder: (context) {
        return ContactListBottomSheet(
          contactNumberListEntity: contactNumberListEntity,
          onCallButtonTap: (selectContact) {
            buildContext.read<CloudTelephonyBloc>().add(
                OnlineOfflineContactsCallEvent(
                    selectedContactNumber: selectContact.toString()));
          },
        );
      },
    );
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

  Future<void> openMap(
      {required LatLng originLatLng, required LatLng destinationLatLng}) async {
    String url = "";
    String urlAppleMaps = "";
    String origin = "${originLatLng.latitude},${originLatLng.longitude}";
    String destination =
        "${destinationLatLng.latitude},${destinationLatLng.longitude}";

    url =
        "${SRPConstants.googleMapURL}${SRPConstants.kOrigin}=$origin&${SRPConstants.kDestination}=$destination";
    if (Platform.isAndroid) {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await launchUrl(Uri.parse(kGoogleMapsPlayStoreUrl));
      }
    } else {
      urlAppleMaps =
          "${SRPConstants.appleMapURL}${SRPConstants.kSAddr}=$origin&${SRPConstants.kDAddr}=$destination";
      if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        await launchUrl(Uri.parse(kAppleGoolgeMapsAppStoreUrl));
      }
    }
  }

  void _showTimeoutPopup() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          image: AppAsset.technical_error,
          title: context.collectionCommonLocalization.srpAlert,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.collectionCommonLocalization.timeoutErrorSRP,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: context.collectionCommonLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
