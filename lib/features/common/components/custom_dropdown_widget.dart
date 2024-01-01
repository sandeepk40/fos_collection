import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../accounts/allocated_accounts/allocated_accounts_constants.dart";

class CustomDropDownWidget extends StatelessWidget {
  const CustomDropDownWidget(
      {Key? key,
      required this.labelText,
      this.valueText = "",
      this.hintText = "",
      this.isMandatoryField = false,
      this.hasError = false,
      required this.openBottomSheet})
      : super(key: key);
  final String labelText;
  final String? valueText;
  final String? hintText;
  final bool isMandatoryField;
  final bool hasError;
  final Function() openBottomSheet;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: Constants.kPadding20,
            left: Constants.kPadding20,
            right: Constants.kPadding20,
          ),
          child: Container(
            child: InputDecorator(
              decoration: InputDecoration(
                  // labelText: labelText,
                  label: Container(
                    color: context.getColor(AppColor.primary_white),
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: Constants.kPadding4,
                          right: Constants.kPadding4),
                      child: isMandatoryField
                          ? Text.rich(
                              TextSpan(
                                children: <InlineSpan>[
                                  WidgetSpan(
                                      child: Text(
                                    labelText,
                                    style: TextStyle(
                                        color: context.getColor(
                                            AppColor.primary_dark_grey)),
                                  )),
                                  WidgetSpan(
                                    child: Text(
                                      "*",
                                      style: TextStyle(
                                        color: context
                                            .getColor(AppColor.primary_red),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )
                          : Text.rich(WidgetSpan(
                              child: Text(labelText,
                                  style: TextStyle(
                                      color: context.getColor(
                                          AppColor.primary_dark_grey))))),
                    ),
                  ),
                  labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: context.getColor(AppColor.primary_dark_grey),
                      ),

                  hintText: hintText,
                  hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.getColor(AppColor.primary_grey)),
                  constraints: BoxConstraints(minHeight: Constants.height56),
                  fillColor: context.getColor(AppColor.primary_white),
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: (hasError)
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_grey),
                    ),
                  ),
                  suffixIcon: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 0.0),
                    child: IconButton(
                      icon: Icon(
                        FOSIcons.drop_down_down_arrow,
                        size: Constants.kSize24,
                        color: context.getColor(AppColor.primary_dark_grey),
                        semanticLabel:
                            AllocatedAccountsConstants.kMenuIconLabel,
                      ),
                      onPressed: () {
                        openBottomSheet();
                      },
                    ), // myIcon is a 48px-wide widget.
                  )),
              child: Text(valueText ?? hintText ?? ""),
            ),
          ),
        ),
      ],
    );
  }
}
