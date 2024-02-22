import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";

import "../../../../../core/components/drodown_menu_widget.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/common_utils.dart";

class AddContactBottomSheet extends StatelessWidget {
  AddContactBottomSheet({super.key});

  TextEditingController ifscCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: context.getColor(AppColor.primary_white),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(Constants.kBorderRadius10),
              topLeft: Radius.circular(Constants.kBorderRadius10))),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              right: Constants.kPadding16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    top: Constants.kPadding16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Add new account",
                            style: AppFonts.georamaSemiBold20,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        FOSIcons.close,
                        color: context.getColor(AppColor.primary_dark_grey),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    )
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: Constants.kPadding20,
                      right: Constants.kPadding20,
                      bottom: Constants.kPadding20),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: Constants.kPadding8,
                        ),
                        child: DropdownMenuWidget(
                            hintText: "Type of customer",
                            isMandatory: true,
                            selectedItem: "",
                            errorIcon: FOSIcons.error_icon,
                            errorText: kRequiredFieldMsg,
                            dropdownItems: [
                              "Barrower",
                              "Co-barrower1",
                              "Co-barrower2",
                              "Co-barrower3",
                              "Co-barrower4"
                            ],
                            onSelected: (String value) {}),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: OutlinedTextFieldWidgetV2(
                          padding: EdgeInsets.only(top: Constants.kSize6),
                          key: ValueKey("k_ifsc_code"),
                          hintText: "",
                          maxLines: 1,
                          labelText: "IFSC code",
                          textEditingController: ifscCodeController,
                          isMandatory: true,
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                            padding: const EdgeInsets.only(
                                top: Constants.kPadding12),
                            child: Text(
                              "Confirm",
                              style: TextStyle(
                                color: context.getColor(AppColor.secondary_blue),
                              ),
                            )),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: OutlinedTextFieldWidgetV2(
                          padding: EdgeInsets.only(top: Constants.kSize6),
                          key: ValueKey("k_ifsc_code"),
                          hintText: "",
                          maxLines: 1,
                          labelText: "Bank name",
                          textEditingController: ifscCodeController,
                          isMandatory: true,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: OutlinedTextFieldWidgetV2(
                          padding: EdgeInsets.only(top: Constants.kSize6),
                          key: ValueKey("k_ifsc_code"),
                          hintText: "",
                          maxLines: 1,
                          labelText: "Account number",
                          textEditingController: ifscCodeController,
                          isMandatory: true,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: OutlinedTextFieldWidgetV2(
                          padding: EdgeInsets.only(top: Constants.kSize6),
                          key: ValueKey("k_ifsc_code"),
                          hintText: "",
                          maxLines: 1,
                          labelText: "Confirm account number",
                          textEditingController: ifscCodeController,
                          isMandatory: true,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: OutlinedTextFieldWidgetV2(
                          padding: EdgeInsets.only(top: Constants.kSize6),
                          key: ValueKey("k_ifsc_code"),
                          hintText: "",
                          maxLines: 1,
                          labelText: "Account holder name",
                          textEditingController: ifscCodeController,
                          isMandatory: true,
                        ),
                      ),

                      Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding14),
                        child: DropdownMenuWidget(
                            hintText: "Account type",
                            isMandatory: true,
                            selectedItem: "",
                            errorIcon: FOSIcons.error_icon,
                            errorText: kRequiredFieldMsg,
                            dropdownItems: [
                              "Savings",
                              "Current",
                            ],
                            onSelected: (String value) {}),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding12,
                          left: Constants.kPadding12,
                          bottom: Constants.kPadding12),
                      child: OutlinedButtonWidget(
                        title: "Cancel",
                        height: Constants.kSize40,
                        width: Constants.kSize128,
                        onButtonPress: () {},
                      ),
                    ),
                  ),
                  SizedBox(
                    width: Constants.kSize8,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding12,
                          right: Constants.kPadding12,
                          bottom: Constants.kPadding12),
                      child: FilledButtonWidget(
                        title: "Save",
                        width: Constants.kSize128,
                        onButtonPress: () {},
                      ),
                    ),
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
