import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";

import "../../core/constants/app_strings.dart";

class CustomDialogBoxWidget extends StatefulWidget {
  final AppAsset? image;
  final String title;

  // Optional fields
  final RichText? subTitle;
  final Widget? additionalText;
  final String? primaryButtonTitle;
  final double primaryButtonWidth;
  final VoidCallback? onPrimaryButtonClick;
  final String? secondaryButtonTitle;
  final double secondaryButtonWidth;
  final VoidCallback? onSecondaryButtonClick;
  final bool isCloseButtonVisible;
  final VoidCallback? onCloseButtonClick;
  final TextStyle? titleTextStyle;
  final bool isColumnButton;
  final bool isGlobalSearch;
  final VoidCallback? onSoaButtonClick;
  CustomDialogBoxWidget({
    Key? key,
    this.image,
    required this.title,
    this.subTitle,
    this.primaryButtonTitle,
    this.primaryButtonWidth = Constants.buttonMinWidth,
    this.onPrimaryButtonClick,
    this.secondaryButtonTitle,
    this.secondaryButtonWidth = Constants.buttonMinWidth,
    this.onSecondaryButtonClick,
    this.additionalText,
    this.isCloseButtonVisible = false,
    this.onCloseButtonClick,
    this.titleTextStyle,
    this.isColumnButton = false,
    this.isGlobalSearch = false,
    this.onSoaButtonClick,
  }) : super(key: key);

  @override
  State<CustomDialogBoxWidget> createState() => _CustomDialogBoxWidgetState();
}

class _CustomDialogBoxWidgetState extends State<CustomDialogBoxWidget> {
  @override
  void initState() {
    // print('value of soa is : ${widget.isSoa}');
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              if (widget.isCloseButtonVisible)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: AppColors.primaryDarkGrey,
                        size: Constants.kSize24,
                      ),
                      onPressed: widget.onCloseButtonClick,
                    ),
                  ],
                ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(Constants.kPadding20),
                    child: widget.image != null
                        ? Image.asset(
                            context.getAsset(widget.image!),
                            package: "dls",
                            width: Constants.kSize240,
                            height: Constants.kSize240,
                          )
                        : SizedBox(),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: Constants.kPadding20,
                        right: Constants.kPadding20,
                        bottom: Constants.kPadding20),
                    child: Text(widget.title,
                        textAlign: TextAlign.center,
                        style: widget.titleTextStyle ??
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                fontSize: Constants.kSize20,
                                fontWeight: FontWeight.w600,
                                color:
                                    context.getColor(AppColor.primary_black))),
                  ),
                  widget.subTitle != null
                      ? Padding(
                          padding: const EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                          ),
                          child: Container(
                            child: widget.subTitle,
                          ))
                      : SizedBox.shrink(),
                  widget.additionalText != null
                      ? Padding(
                          padding: const EdgeInsets.only(
                            left: Constants.kPadding20,
                            right: Constants.kPadding20,
                            top: Constants.kPadding20,
                          ),
                          child: Container(
                            child: widget.additionalText,
                          ))
                      : SizedBox.shrink(),
                  if (widget.isColumnButton &&
                      widget.primaryButtonTitle != null &&
                      widget.secondaryButtonTitle != null)
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: Constants.kSize72),
                      child: Column(
                        children: [
                          FilledButtonWidget(
                            title: widget.secondaryButtonTitle ?? "",
                            width: Constants.kSize128,
                            onButtonPress: widget.onSecondaryButtonClick,
                          ),
                          OutlinedButtonWidget(
                            title: widget.primaryButtonTitle ?? "",
                            height: Constants.kSize40,
                            width: double.maxFinite,
                            onButtonPress: widget.onPrimaryButtonClick,
                          ),
                        ],
                      ),
                    ),
                  if (!widget.isColumnButton &&
                      widget.primaryButtonTitle != null &&
                      widget.secondaryButtonTitle != null)
                    widget.isGlobalSearch
                        ? Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: Constants.kPadding20,
                                          left: Constants.kPadding12,
                                          bottom: Constants.kPadding16),
                                      child: OutlinedButtonWidget(
                                        title: widget.primaryButtonTitle ?? "",
                                        height: Constants.kSize40,
                                        width: Constants.kSize128,
                                        onButtonPress:
                                            widget.onPrimaryButtonClick,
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
                                          bottom: Constants.kPadding16),
                                      child: OutlinedButtonWidget(
                                        title: kViewSOA,
                                        width: widget.secondaryButtonWidth,
                                        onButtonPress: widget.onSoaButtonClick,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  // top: Constants.kPadding20,
                                  right: Constants.kPadding12,
                                  left: Constants.kPadding12,
                                  bottom: Constants.kPadding16,
                                ),
                                child: FilledButtonWidget(
                                  title: widget.secondaryButtonTitle ?? "",
                                  width: Constants.kSize128,
                                  onButtonPress: widget.onSecondaryButtonClick,
                                ),
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: Constants.kPadding20,
                                      left: Constants.kPadding12,
                                      bottom: Constants.kPadding28),
                                  child: OutlinedButtonWidget(
                                    title: widget.primaryButtonTitle ?? "",
                                    height: Constants.kSize40,
                                    width: Constants.kSize128,
                                    onButtonPress: widget.onPrimaryButtonClick,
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
                                    title: widget.secondaryButtonTitle ?? "",
                                    width: widget.secondaryButtonWidth,
                                    onButtonPress:
                                        widget.onSecondaryButtonClick,
                                  ),
                                ),
                              ),
                            ],
                          )
                  else if (widget.primaryButtonTitle != null &&
                      widget.secondaryButtonTitle == null)
                    Container(
                      constraints:
                          BoxConstraints(maxWidth: widget.primaryButtonWidth),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: Constants.kPadding20,
                            bottom: Constants.kPadding28),
                        child: FilledButtonWidget(
                          title: widget.primaryButtonTitle ?? "",
                          width: widget.primaryButtonWidth,
                          onButtonPress: widget.onPrimaryButtonClick,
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
  }
}
