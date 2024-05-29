import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";

class NACHStatusDialogWidget extends StatelessWidget {
  NACHStatusDialogWidget(
      {Key? key,
      this.image,
      required this.title,
      this.beneficiaryName,
      this.accountStatus,
      this.additionalText,
      this.declarationText,
      this.primaryButtonTitle,
      this.primaryButtonWidth = Constants.buttonMinWidth,
      this.onPrimaryButtonClick,
      this.secondaryButtonTitle,
      this.secondaryButtonWidth = Constants.buttonMinWidth,
      this.onSecondaryButtonClick,
      this.isCloseButtonVisible = false,
      this.onCloseButtonClick,
      this.titleTextStyle,
      this.accountNumber,
      this.isInfoIconVisible = false})
      : super(key: key);

  final AppAsset? image;
  final String title;

  // Optional fields
  final String? beneficiaryName;
  final String? accountStatus;
  final String? additionalText;
  final String? declarationText;
  final String? primaryButtonTitle;
  final double primaryButtonWidth;
  final VoidCallback? onPrimaryButtonClick;
  final String? secondaryButtonTitle;
  final double secondaryButtonWidth;
  final VoidCallback? onSecondaryButtonClick;
  final bool isCloseButtonVisible;
  final VoidCallback? onCloseButtonClick;
  final TextStyle? titleTextStyle;
  late ValueNotifier<bool>? declarationCheckBoxNotifier;
  final String? accountNumber;
  final bool isInfoIconVisible;

  @override
  Widget build(BuildContext context) {
    declarationCheckBoxNotifier = ValueNotifier<bool>(
        declarationText == null || (declarationText?.isEmpty ?? false)
            ? true
            : false);
    return ValueListenableBuilder<bool>(
        valueListenable: declarationCheckBoxNotifier!,
        builder: (context, value, child) {
          return Center(
            child: AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Constants.kSize8),
              ),
              contentPadding: EdgeInsets.zero,
              content: Container(
                width: MediaQuery.of(context).size.width - Constants.kPadding28,
                child: Stack(
                  alignment: AlignmentDirectional.topCenter,
                  children: [
                    if (isCloseButtonVisible)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              color: AppColors.primaryDarkGrey,
                              size: Constants.kSize24,
                            ),
                            onPressed: onCloseButtonClick,
                          ),
                        ],
                      ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(Constants.kPadding20),
                          child: image != null
                              ? Image.asset(
                                  context.getAsset(image!),
                                  package: "dls",
                                  width: Constants.kSize240,
                                  height: Constants.kSize240,
                                )
                              : IgnorePointer(),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: Constants.kPadding20,
                              right: Constants.kPadding20,
                              bottom: Constants.kPadding20),
                          child: Text(title,
                              textAlign: TextAlign.center,
                              style: titleTextStyle ??
                                  Theme.of(context)
                                      .textTheme
                                      .displayLarge
                                      ?.copyWith(
                                          fontSize: Constants.kSize20,
                                          fontWeight: FontWeight.w600,
                                          color: context.getColor(
                                              AppColor.primary_black))),
                        ),
                        beneficiaryName != null &&
                                (beneficiaryName?.isNotEmpty ?? false)
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        context.allocatedAccountLocalization
                                            .beneficiaryName,
                                        textAlign: TextAlign.center,
                                        style: titleTextStyle ??
                                            Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    fontSize: Constants.kSize14,
                                                    fontWeight: FontWeight.w400,
                                                    color: context.getColor(
                                                        AppColor
                                                            .primary_black))),
                                    Flexible(
                                      child: Text(beneficiaryName ?? "",
                                          textAlign: TextAlign.center,
                                          maxLines: 3,
                                          style: titleTextStyle ??
                                              Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      fontSize:
                                                          Constants.kSize14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: context.getColor(
                                                          AppColor
                                                              .primary_black))),
                                    ),
                                  ],
                                ))
                            : IgnorePointer(),
                        accountStatus != null &&
                                (accountStatus?.isNotEmpty ?? false)
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  top: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        context.allocatedAccountLocalization
                                            .accountStatus,
                                        textAlign: TextAlign.center,
                                        style: titleTextStyle ??
                                            Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    fontSize: Constants.kSize14,
                                                    fontWeight: FontWeight.w400,
                                                    color: context.getColor(
                                                        AppColor
                                                            .primary_black))),
                                    Text(accountStatus ?? "",
                                        textAlign: TextAlign.center,
                                        style: titleTextStyle ??
                                            Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    fontSize: Constants.kSize14,
                                                    fontWeight: FontWeight.w600,
                                                    color: context.getColor(
                                                        AppColor
                                                            .primary_black))),
                                  ],
                                ))
                            : IgnorePointer(),
                        accountNumber != null &&
                                (accountNumber?.isNotEmpty ?? false)
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  top: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        "${context.allocatedAccountLocalization.beneficiaryAccountNo}: ",
                                        textAlign: TextAlign.center,
                                        style: titleTextStyle ??
                                            Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    fontSize: Constants.kSize14,
                                                    fontWeight: FontWeight.w400,
                                                    color: context.getColor(
                                                        AppColor
                                                            .primary_black))),
                                    Text(accountNumber ?? "",
                                        textAlign: TextAlign.center,
                                        style: titleTextStyle ??
                                            Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    fontSize: Constants.kSize14,
                                                    fontWeight: FontWeight.w600,
                                                    color: context.getColor(
                                                        AppColor
                                                            .primary_black))),
                                  ],
                                ))
                            : IgnorePointer(),
                        additionalText != null &&
                                (additionalText?.isNotEmpty ?? false)
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                  top: Constants.kPadding12,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Visibility(
                                      visible: isInfoIconVisible,
                                      child: Container(
                                        width: Constants.kSize18,
                                        height: Constants.kSize18,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: context.getColor(AppColor
                                              .secondary_orange), // Circular background color
                                        ),
                                        child: Icon(
                                          FOSIcons.filled_info,
                                          color: context
                                              .getColor(AppColor.primary_white),
                                          size: Constants.kSize18,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(additionalText ?? "",
                                          textAlign: TextAlign.center,
                                          style: titleTextStyle ??
                                              Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      fontSize:
                                                          Constants.kSize14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: context.getColor(
                                                          AppColor
                                                              .primary_black))),
                                    ),
                                  ],
                                ))
                            : IgnorePointer(),
                        declarationText != null &&
                                (declarationText?.isNotEmpty ?? false)
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: Constants.kPadding20,
                                  right: Constants.kPadding20,
                                  top: Constants.kPadding20,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Checkbox(
                                      value: declarationCheckBoxNotifier?.value,
                                      activeColor: AppColors.secondaryBlue,
                                      onChanged: (value) {
                                        declarationCheckBoxNotifier?.value =
                                            value!;
                                      },
                                    ),
                                    Flexible(
                                      child: Text(declarationText ?? "",
                                          style: titleTextStyle ??
                                              Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      fontSize:
                                                          Constants.kSize14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: context.getColor(
                                                          AppColor
                                                              .primary_black))),
                                    ),
                                  ],
                                ))
                            : IgnorePointer(),
                        if (primaryButtonTitle != null &&
                            (primaryButtonTitle?.isNotEmpty ?? false) &&
                            secondaryButtonTitle != null &&
                            (secondaryButtonTitle?.isNotEmpty ?? false))
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: Constants.kPadding20,
                                      left: Constants.kPadding12,
                                      bottom: Constants.kPadding28),
                                  child: OutlinedButtonWidget(
                                    title: primaryButtonTitle ?? "",
                                    height: Constants.kSize40,
                                    width: Constants.kSize128,
                                    onButtonPress: onPrimaryButtonClick,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: Constants.kSize8,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: Constants.kPadding20,
                                      right: Constants.kPadding12,
                                      bottom: Constants.kPadding28),
                                  child: FilledButtonWidget(
                                    title: secondaryButtonTitle ?? "",
                                    width: secondaryButtonWidth,
                                    onButtonPress:
                                        declarationCheckBoxNotifier?.value ??
                                                false
                                            ? onSecondaryButtonClick
                                            : null,
                                  ),
                                ),
                              ),
                            ],
                          )
                        else if (secondaryButtonTitle != null &&
                            (secondaryButtonTitle?.isNotEmpty ?? false))
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: Constants.kSize135,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding20,
                                  bottom: Constants.kPadding28),
                              child: FilledButtonWidget(
                                title: secondaryButtonTitle ?? "",
                                width: Constants.kSize135,
                                onButtonPress: onSecondaryButtonClick,
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            height: Constants.kSize28,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
