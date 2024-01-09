import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "../constants/app_strings.dart";

class UserRestrictionsDialogHelper {
  static void showPopUp(
      {required BuildContext buildContext,
      required String text,
      required String navigationType}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.technical_error,
          title: text,
          primaryButtonTitle: kSetting,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            if (navigationType.contains("date")) {
              AppSettings.openAppSettings(type: AppSettingsType.date);
            } else if (navigationType.contains("gps")) {
              Geolocator.openLocationSettings();
            } else if (navigationType.contains("airplane")) {
              AppSettings.openAppSettings(type: AppSettingsType.device);
            } else if (navigationType.contains("network")) {
              AppSettings.openAppSettingsPanel(
                  AppSettingsPanelType.internetConnectivity);
            }
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
