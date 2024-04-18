import "package:dls/assets/app_asset.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fnc/notification_center.dart";
import "package:fnc/notification_centre_keys.dart";
import "package:localization/localization.dart";

import "../../../core/extensions/collection_localization_extension.dart";
import "../../widgets/custom_dialog_box_widget.dart";
import "../services/domain/repository/battery_manager.dart";

class BatteryStatusDialogHelper {
  static Future showLowBatteryDialog({
    required BuildContext buildContext,
    required BatteryLevelStatus batteryLevelStatus,
    Function? onPrimaryButtonClick,
  }) {
    String titleText = "";
    String subTitleText = "";
    if (batteryLevelStatus == BatteryLevelStatus.warning) {
      titleText =
          buildContext.collectionCommonLocalization.lowBatteryWarningTitle;
      subTitleText =
          buildContext.collectionCommonLocalization.lowBatteryWarningSubTitle;
    } else if (batteryLevelStatus == BatteryLevelStatus.danger) {
      titleText =
          buildContext.collectionCommonLocalization.lowBatteryDangerTitle;
      subTitleText =
          buildContext.collectionCommonLocalization.lowBatteryDangerTitle;
    }
    return showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async {
            // Prevent back button popup is shown
            return false;
          },
          child: CustomDialogBoxWidget(
            image: AppAsset.withdraw_prompt,
            title: titleText,
            subTitle: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                      text: subTitleText,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: context.getColor(AppColor.primary_dark_grey))),
                ])),
            primaryButtonTitle: context.allocatedAccountLocalization.okText,
            onPrimaryButtonClick: () {
              if (onPrimaryButtonClick != null) {
                onPrimaryButtonClick.call();
              } else {
                if (batteryLevelStatus == BatteryLevelStatus.danger) {
                  NotificationCenter()
                      .notify(NotificationCentreKey.tokenExpiry.name);
                } else {
                  Navigator.of(context).pop();
                }
              }
            },
          ),
        );
      },
      barrierDismissible: false,
    );
  }
}
