import "dart:collection";
import "dart:io";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "no_data_found_widget.dart";
import "package:localization/localization.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../widgets/custom_dialog_box_widget.dart";
import "table_widget.dart" as table;
import "../../../domain/entities/location_history_entity.dart";

class LocationHistoryWidget extends StatelessWidget {
  const LocationHistoryWidget({super.key, required this.locationHistoryEntity});
  final LocationHistoryEntity? locationHistoryEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: locationHistoryEntity != null &&
              (locationHistoryEntity?.lastVisitedAddress != null ||
                  locationHistoryEntity?.lastReceiptGenerationAddress != null)
          ? SingleChildScrollView(
              child: Column(
                children: [
                  table.TableWidget(
                    keyValueHash: locationHistoryDetails(context),
                    callBacksMap: getCallBacksMap(),
                  ),
                ],
              ),
            )
          : NoDataFoundWidget(),
    );
  }

  LinkedHashMap<String, List<table.TableCell>> locationHistoryDetails(
      BuildContext context) {
    LinkedHashMap<String, List<table.TableCell>> data = LinkedHashMap();
    data[kLastVisitAddressTitle] = [
      table.TableCell(
          cellText: context.allocatedAccountLocalization.viewOnMap,
          isHyperLink: true)
    ];
    data[kLastReceiptGeneratedAddressTitle] = [
      table.TableCell(
          cellText: context.allocatedAccountLocalization.viewOnMap,
          isHyperLink: true)
    ];
    return data;
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};

    Map<int, void Function(BuildContext)>? lastVisitAddressCallBackMap =
        <int, void Function(BuildContext)>{};

    Map<int, void Function(BuildContext)>?
        lastReceiptGenerationAddressCallBackMap =
        <int, void Function(BuildContext)>{};

    lastVisitAddressCallBackMap.putIfAbsent(0, () => onLastVisitAddressTap);
    lastReceiptGenerationAddressCallBackMap.putIfAbsent(
        0, () => onLastReceiptGeneratedAddressTap);

    callBacksMap.putIfAbsent(
        kLastVisitAddressTitle, () => lastVisitAddressCallBackMap);
    callBacksMap.putIfAbsent(kLastReceiptGeneratedAddressTitle,
        () => lastReceiptGenerationAddressCallBackMap);
    return callBacksMap;
  }

  void onLastVisitAddressTap(BuildContext context) {
    var lastVisitAddress = locationHistoryEntity?.lastVisitedAddress;
    openMap(context, lastVisitAddress?.latitude ?? 0.0,
        lastVisitAddress?.longitude ?? 0.0);
  }

  void onLastReceiptGeneratedAddressTap(BuildContext context) {
    var lastReceiptGenerationAddress =
        locationHistoryEntity?.lastReceiptGenerationAddress;
    openMap(context, lastReceiptGenerationAddress?.latitude ?? 0.0,
        lastReceiptGenerationAddress?.longitude ?? 0.0);
  }

  Future<void> openMap(BuildContext context, double lat, double lng) async {
    if (lat == 0.0 && lng == 0.0) {
      return;
    }
    String url = "";
    String urlAppleMaps = "";
    if (Platform.isAndroid) {
      url = "$kAndroidGoogleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        if (context.mounted) {
          _noNavigationAppDialogPopup(context);
        }
      }
    } else {
      urlAppleMaps = "$kAppleMapsUrl$lat,$lng";
      url = "$kAppleGooleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else {
        if (context.mounted) {
          _noNavigationAppDialogPopup(context);
        }
      }
    }
  }

  Future<void> _noNavigationAppDialogPopup(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_noNavigationApp"),
          image: AppAsset.technical_error,
          title: context.allocatedAccountLocalization.noNavigationAppTitle,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text:
                    context.allocatedAccountLocalization.noNavigationAppMessage,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
