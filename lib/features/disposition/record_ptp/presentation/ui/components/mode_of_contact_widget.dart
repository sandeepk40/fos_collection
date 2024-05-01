import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/radiobutton/models/sub_options.dart";
import "package:dls/widgets/radiobutton/radio_button_v2_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/material.dart";

class ModeOfContactWidget extends StatelessWidget {
  final String title;
  final bool isMandatory;
  final List<String>? radioOptions;
  final String? selectedOption;
  final TextStyle? titleTextStyle;
  final Function(String)? onSelected;
  final bool? isEnabled;

  ModeOfContactWidget({
    Key? key,
    required this.title,
    this.isMandatory = false,
    this.radioOptions,
    this.selectedOption,
    this.isEnabled = true,
    this.titleTextStyle = const TextStyle(),
    this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<SubOptions> subOptionsList = [];
    for (var value in radioOptions ?? []) {
      subOptionsList
          .add(SubOptions(title: value, isEnabled: isEnabled ?? true));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
          child: Text.rich(
            TextSpan(
              children: <InlineSpan>[
                WidgetSpan(
                    child: Text(
                  title,
                  style: titleTextStyle,
                )),
                WidgetSpan(
                  child: Visibility(
                    visible: isMandatory,
                    child: Text(
                      "*",
                      style: TextStyle(
                        color: context.getColor(AppColor.primary_red),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        RadioButtonV2Widget(
          optionList: subOptionsList,
          onRadioButtonSelection: ({required String selectedValue}) async {
            onSelected?.call(selectedValue);
          },
          selectedOption: selectedOption ?? "",
          disabled: !(isEnabled ?? true),
          title: "",
        )
      ],
    );
  }
}
