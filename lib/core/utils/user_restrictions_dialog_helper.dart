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
      required RestrictionType navigationType}) {
    switch (navigationType) {
      case RestrictionType.autoTimeZone:
        _showPopup(buildContext, kAutoTimeZoneError, navigationType);
        break;
      case RestrictionType.gps:
        _showPopup(buildContext, kGpsError, navigationType);
        break;
      case RestrictionType.airplane:
        _showPopup(buildContext, kAirplaneError, navigationType);
        break;
      case RestrictionType.network:
        _showPopup(buildContext, kNetworkError, navigationType);
        break;
      default:
        break;
    }
  }

  static void _showPopup(BuildContext buildContext, String textError,
      RestrictionType navigationType) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
            image: AppAsset.technical_error,
            title: textError,
            primaryButtonTitle: kSetting,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              switch (navigationType) {
                case RestrictionType.autoTimeZone:
                  AppSettings.openAppSettings(type: AppSettingsType.date);
                  break;
                case RestrictionType.gps:
                  Geolocator.openLocationSettings();
                  break;
                case RestrictionType.airplane:
                  AppSettings.openAppSettings(type: AppSettingsType.device);
                  break;
                case RestrictionType.network:
                  AppSettings.openAppSettingsPanel(
                      AppSettingsPanelType.internetConnectivity);
                  break;
                default:
                  break;
              }
            });
      },
      barrierDismissible: false,
    );
  }
}
