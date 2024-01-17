import "dart:io";
import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/custom_dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:geolocator/geolocator.dart";
import "../constants/app_strings.dart";

class UserRestrictionsDialogHelper {
  static void showPopUp(
      {required BuildContext buildContext,
      required RestrictionType restrictionType}) {
    switch (restrictionType) {
      case RestrictionType.autoTimeZone:
        _showPopup(buildContext, kAutoTimeZoneError, restrictionType);
        break;
      case RestrictionType.gps:
        _showPopup(buildContext, kGpsError, restrictionType);
        break;
      case RestrictionType.airplane:
        _showPopup(buildContext, kAirplaneError, restrictionType);
        break;
      case RestrictionType.network:
        _showPopup(buildContext, kNetworkError, restrictionType);
        break;
      default:
        break;
    }
  }

  static void _showPopup(BuildContext buildContext, String textError,
      RestrictionType restrictionType) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.technical_error,
            title: textError,
            primaryButtonTitle: kSetting,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              if(Platform.isIOS){
                AppSettings.openAppSettings(type: AppSettingsType.device);
                return;
              }
              switch (restrictionType) {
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
