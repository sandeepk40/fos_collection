import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/components/custom_button.dart";
import "../../../../../../core/components/custom_radio_button.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";

class WrongSingleContactWidget extends StatefulWidget {
  final String? contactNumber;
  final Function(String? mobileNumber)? onCallTapped;
  WrongSingleContactWidget({this.contactNumber, this.onCallTapped});

  @override
  WrongSingleContactWidgetState createState() =>
      WrongSingleContactWidgetState(contactNumber);
}

class WrongSingleContactWidgetState extends State<WrongSingleContactWidget> {
  final String? contactNumber;

  WrongSingleContactWidgetState(this.contactNumber);
  String selectedValue = "";

  @override
  Widget build(BuildContext context) {
    String buttonText = context.allocatedAccountLocalization.callNowText;

    return Wrap(
      children: [
        Padding(
            padding: const EdgeInsets.fromLTRB(10, 25, 10, 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning,
                  color: AppColors.darkErrorRed,
                ),
                Text(
                  context.allocatedAccountLocalization.wrongContactNumberText,
                  style: TextStyle(
                      color: AppColors.darkErrorRed,
                      fontWeight: FontWeight.bold),
                )
              ],
            )),
        CustomRadioButton(
          actualValue: contactNumber,
          label: contactNumber,
          fontSize: 18.0,
          group: selectedValue,
          radioColor: context.getColor(AppColor.primary_black),
          textColor: context.getColor(AppColor.primary_black),
          onPressed: () => {
            setState(() {
              selectedValue = contactNumber ?? "";
            })
          },
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: SizedBox(
            width: double.infinity,
            child: CustomButton(
              borderColor: kLightGreyColor,
              label: buttonText,
              style: TextStyle(color: context.getColor(AppColor.primary_white)),
              backgroundColor: MaterialStateColor.resolveWith(
                  (states) => context.getColor(AppColor.primary_black)),
              onPressed: () {
                if (selectedValue.isNotEmpty) {
                  widget.onCallTapped!(selectedValue);
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Future<void> doAction() async {
    if (selectedValue == "") {
      return;
    }
    // context.read<AccountDetailsBloc>().add(
    //     DecideOnlineCall(borrowerDetailsEntity: borrowerDetailsEntity,contactActionItemType: actionItemType));
  }
}
