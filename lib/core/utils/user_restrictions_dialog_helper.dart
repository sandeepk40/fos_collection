import "dart:io";
import "package:app_settings/app_settings.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:geolocator/geolocator.dart";
import "package:localization/localization.dart";
import "../../features/widgets/custom_dialog_box_widget.dart";
import "../constants/app_constants.dart";
import "../extensions/collection_localization_extension.dart";

class UserRestrictionsDialogHelper {
  static void showPopUp(
      {required BuildContext buildContext,
      required RestrictionType restrictionType}) {
    switch (restrictionType) {
      case RestrictionType.autoTimeZone:
        _showPopup(
            buildContext,
            buildContext.collectionCommonLocalization
                .pleaseEnableAutomaticDateAndTimeText,
            restrictionType);
        break;
      case RestrictionType.gps:
        _showPopup(
            buildContext,
            buildContext.collectionCommonLocalization.pleaseEnableGPSText,
            restrictionType);
        break;
      case RestrictionType.airplane:
        _showPopup(
            buildContext,
            buildContext
                .collectionCommonLocalization.pleaseConnectToMobileDataText,
            restrictionType);
        break;
      case RestrictionType.network:
        _showPopup(
            buildContext,
            buildContext
                .collectionCommonLocalization.pleaseConnectToMobileDataText,
            restrictionType);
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
            primaryButtonTitle:
                context.collectionCommonLocalization.settingText,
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

  static void showPopupForMoreScreen(
      BuildContext buildContext, String title, String subTitle) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_success,
            title: title,
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
            });
      },
      barrierDismissible: false,
    );
  }

  static void showPopupForSuccessPrimaryNumber({
    required BuildContext buildContext, required String title, required String subTitle, required VoidCallback onVerify}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_success,
            title: title,
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle:"Verify",
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              onVerify.call();
            });
      },
      barrierDismissible: false,
    );
  }
  static void showPopupForOTPScreen(
      {required BuildContext buildContext,
        required String title,
        required String subTitle,
        required bool isDismissBackScreen}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_warning,
            title: title,
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle:
            context.dispositionAndDepositionLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              if (isDismissBackScreen) {
                Navigator.pop(buildContext);
              }
            });
      },
      barrierDismissible: false,
    );
  }
  static void onBackButtonPopup(BuildContext buildContext) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.dispositionAndDepositionLocalization
                    .youHaveUnsavedInformationText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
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
