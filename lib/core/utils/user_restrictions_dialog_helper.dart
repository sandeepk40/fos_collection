import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:geolocator/geolocator.dart";
import "../constants/app_strings.dart";

class UserRestrictionsDialogHelper {
  static void showPopUp(
      {required BuildContext buildContext,
      required String text,
      required RestrictionType navigationType}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.technical_error,
          title: text,
          primaryButtonTitle: kSetting,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            if (navigationType==RestrictionType.autoTimeZone) {
              AppSettings.openAppSettings(type: AppSettingsType.date);
            } else if (navigationType==RestrictionType.gps) {
              Geolocator.openLocationSettings();
            } else if (navigationType==RestrictionType.airplane) {
              AppSettings.openAppSettings(type: AppSettingsType.device);
            } else if (navigationType==RestrictionType.network) {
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
