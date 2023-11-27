import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/cupertino.dart";

class ModeOfContactWidget extends StatefulWidget {
  String title;
  bool isMandatory;
  List<String>? radioOptions;
  final selectedOption;
  TextStyle? titleTextStyle;
  Function(String)? onSelected;

  ModeOfContactWidget({
    Key? key,
    required this.title,
    this.isMandatory = false,
    this.radioOptions,
    this.selectedOption,
    this.onSelected,
    this.titleTextStyle = const TextStyle(),
  }) : super(key: key);

  @override
  State<ModeOfContactWidget> createState() => ModeOfContactWidgetState();
}

class ModeOfContactWidgetState extends State<ModeOfContactWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Constants.kPadding20),
          child: Text.rich(
            TextSpan(
              children: <InlineSpan>[
                WidgetSpan(
                    child: Text(
                  widget.title,
                  style: widget.titleTextStyle,
                )),
                WidgetSpan(
                  child: Visibility(
                    visible: widget.isMandatory,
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
        RadioButtonWidget(
            optionsList: widget.radioOptions ?? [],
            onOptionSelected: (p0) => {widget.onSelected?.call(p0)},
            selectedOption: widget.selectedOption)
      ],
    );
  }
}
