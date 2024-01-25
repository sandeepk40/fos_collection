import "dart:io";
import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:geolocator/geolocator.dart";
import "../../features/widgets/custom_dialog_box_widget.dart";
import "../extensions/collection_localization_extension.dart";

class UserRestrictionsDialogHelper {
  static void showPopUp(
      {required BuildContext buildContext,
      required RestrictionType restrictionType}) {
    switch (restrictionType) {
      case RestrictionType.autoTimeZone:
        _showPopup(buildContext, buildContext.collectionCommonLocalization.pleaseEnableAutomaticDateAndTimeText, restrictionType);
        break;
      case RestrictionType.gps:
        _showPopup(buildContext, buildContext.collectionCommonLocalization.pleaseEnableGPSText, restrictionType);
        break;
      case RestrictionType.airplane:
        _showPopup(buildContext, buildContext.collectionCommonLocalization.pleaseConnectToMobileDataText, restrictionType);
        break;
      case RestrictionType.network:
        _showPopup(buildContext, buildContext.collectionCommonLocalization.pleaseConnectToMobileDataText, restrictionType);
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
            primaryButtonTitle: context.collectionCommonLocalization.settingText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              if (Platform.isIOS) {
                AppSettings.openAppSettings();
              } else {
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
              }
            });
      },
      barrierDismissible: false,
    );
  }
}
