import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";

import "../constants/app_strings.dart";

class UserRestrictionsDialogHelper{
  static void showPopUp(BuildContext buildContext,String text) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.technical_error,
          title: text,
          primaryButtonTitle: kSetting,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            if(text.contains("date")){
              AppSettings.openAppSettings(type:AppSettingsType.date);
            } else if(text.contains("GPS")){
              Geolocator.openLocationSettings();
            }
            else if(text.contains("airplane")){

            }else if(text.contains("mobile")){
              AppSettings.openAppSettingsPanel(AppSettingsPanelType.internetConnectivity);

            }

          },
        );
      },
      barrierDismissible: false,
    );
  }

}