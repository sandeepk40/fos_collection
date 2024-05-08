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

import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/fe_tracking_bloc.dart";
import "../bloc/fe_tracking_event.dart";
import "../bloc/fe_tracking_state.dart";

class FETrackingScreen extends StatelessWidget {
  const FETrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FETrackingBloc()..add(FETrackingInitialEvent()),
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

  void _onMapCreated(GoogleMapController googleMapController) {
    mapController = googleMapController;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FETrackingBloc, FETrackingState>(
      listener: (context, state) {},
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
                              ?.push(MaterialPageRoute(builder: (context) {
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
          body: Stack(
            children: [
              if (state.status == FETrackingStatus.success) ...[
                Column(
                  children: [
                    Expanded(
                      child: GoogleMap(
                        onMapCreated: _onMapCreated,
                        onTap: (latLng) {},
                        initialCameraPosition: CameraPosition(
                            target: state.currentLocation ?? LatLng(0, 0),
                            zoom: 12.0),
                      ),
                    ),
                  ],
                ),
              ],
              if (state.status == FETrackingStatus.loading) ...[
                Container(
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
          ),
        );
      },
    );
  }
}
