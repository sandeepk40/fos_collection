
import "package:dls/assets/json_key.dart";
import "package:dls/widgets/text_field/outlined_text_field_currency_widget.dart";
import "package:dotted_border/dotted_border.dart";
import 'package:flutter/material.dart';
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import 'package:dls/widgets/drop_down/drop_down_summary_widget.dart';

import "../../record_ptp_mom_constants.dart";
import "components/fc_card.dart";
import "components/image_capture_component.dart";

class RecordPtpMomScreen extends StatefulWidget {
  const RecordPtpMomScreen({super.key});

  @override
  State<RecordPtpMomScreen> createState() => _RecordPtpMomScreenState();
}

class _RecordPtpMomScreenState extends State<RecordPtpMomScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          RecordPtpMomConstants.kRecordPTPMOM,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        trailingIcons: [
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "menuIcon",
            ),
            onPressed: () {},
          )
        ],
      ),
      body: Container(
        color: AppColors.primaryBackgroundWhite,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: FCCard(
                  color: AppColors.primaryWhite,
                  margin: EdgeInsets.only(
                    left: Constants.kPadding20,
                    right: Constants.kPadding20,
                    top: Constants.kPadding16,
                    bottom: Constants.kPadding40,
                  ),
                  padding: EdgeInsets.symmetric(vertical: Constants.kPadding12),
                  child: Wrap(
                    runSpacing: Constants.kSize8, // to apply margin in the cross axis of the wrap
                    children: [
                      DropDownSummaryWidget(
                        dropdownItems: ["Customer", "Customer Relative/ Friend/ Other", "Office staff", "Neighbour", "Co-borrower"],
                        selectedOption: "",
                        title: "Person contacted",
                        jsonKey: "",
                        isEditable: true,
                        onDropDownSelection: (String? selection) {},
                        onEditableChange: (bool editable) {},
                        isMandatory: true,
                      ),
                      DropDownSummaryWidget(
                        dropdownItems: ["Promise to pay", "Promise to pay - Walk-in to branch", "Follow up"],
                        selectedOption: "",
                        title: "Disposition",
                        jsonKey: "",
                        isEditable: true,
                        onDropDownSelection: (String? selection) {},
                        onEditableChange: (bool editable) {},
                        isMandatory: true,
                      ),
                      OutlinedTextFieldCurrencyWidget(
                        prefixText: " ₹ ",
                        title: "Amount",
                        subtitle: "Subtitle Text",
                        isMandatory: true,
                        isEditable: false,
                        fieldLength: 12,
                        keyBoardType: TextInputType.number,
                        value: "123",
                        jsonKey: JsonKey.requestedLoanAmount.name,
                        labelText: "Currency",
                        isError: true,
                        helperText: "Please enter amount",
                      ),
                      Padding(
                        padding: const EdgeInsets.all(Constants.kPadding20),
                        child: DottedBorder(
                            dashPattern: [6, 6],
                            color: Colors.grey,
                          strokeWidth: 3,
                            borderType: BorderType.RRect,
                            radius: Radius.circular(8),
                            child: ClipRRect(
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: ImageCaptureWidget("Vehicle Image",(){}),
                              ),
                            ),
                        ),
                      )

                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  bottom: Constants.kPadding20),
              child: FilledButtonWidget(
                onButtonPress: null,
                title: RecordPtpMomConstants.kSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  }
