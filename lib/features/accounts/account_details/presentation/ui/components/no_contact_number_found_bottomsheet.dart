import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/bottom_sheet/bottom_sheet_widget.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";

class NoContactBottomsheet extends StatefulWidget {
  final ContactActionItemType contactActionItemType;
  const NoContactBottomsheet({
    super.key,
    required this.contactActionItemType,
  });
  @override
  State<NoContactBottomsheet> createState() => _NoContactBottomsheetState();
}

class _NoContactBottomsheetState extends State<NoContactBottomsheet> {
  String getErrorMessage(ContactActionItemType contactActionItemType) {
    if (ContactActionItemType.whatsApp.name == contactActionItemType.name) {
      return "No mobile number exists to contact borrower via whatsapp";
    } else if (ContactActionItemType.sms.name == contactActionItemType.name) {
      return "No mobile number exists to contact borrower via sms";
    }
    return "No contact found";
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetWidget(
      content: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.clear,
                  size: Constants.kSize20,
                  color: context.getColor(AppColor.primary_black),
                  semanticLabel: "crossButton",
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            Icon(
              FOSIcons.rejection_error,
              size: Constants.kSize80,
              color: context.getColor(AppColor.dark_error_red),
              semanticLabel: "rejectionIcon",
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding48,
                  right: Constants.kPadding48,
                  top: Constants.kPadding20),
              child: Text(getErrorMessage(widget.contactActionItemType),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: Constants.kSize20,
                      )),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                  right: Constants.kPadding20,
                  top: Constants.kPadding12,
                  bottom: Constants.kPadding12),
              child: Divider(),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: Constants.kSize50,
                    bottom: Constants.kSize30,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        FOSIcons.plus_icon,
                        size: Constants.kSize16,
                        color: context.getColor(
                          AppColor.secondary_blue,
                        ),
                      ),
                      SizedBox(width: Constants.kSize10),
                      Text("Add contact number",
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontSize: Constants.kSize18,
                                  color: context
                                      .getColor(AppColor.secondary_blue))),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
