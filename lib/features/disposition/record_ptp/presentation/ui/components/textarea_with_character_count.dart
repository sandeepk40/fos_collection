import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";

class TextAreaWithCharacterCountWidget extends StatefulWidget {
  final int? maxLength;
  final int maxLines;
  final String labelText;
  final bool isMandatory;
  final List<TextInputFormatter>? inputFormat;
  final String textValue;
  final Function(String)? onSelected;

  TextAreaWithCharacterCountWidget(
      {Key? key,
      this.onSelected,
      this.maxLength,
      this.maxLines = 0,
      this.labelText = "",
      this.isMandatory = false,
      this.textValue = "",
      this.inputFormat})
      : super(key: key);

  @override
  State<TextAreaWithCharacterCountWidget> createState() =>
      TextAreaWithCharacterCountWidgetState();
}

class TextAreaWithCharacterCountWidgetState
    extends State<TextAreaWithCharacterCountWidget> {
  int count = 0;
  late TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    textEditingController.text = widget.textValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedTextFieldWidget(
          inputFormatters: widget.inputFormat != null ? widget.inputFormat : [],
          isMandatory: widget.isMandatory,
          maxLines: widget.maxLines,
          maxChars: widget.maxLength,
          onChanged: (value) {
            setState(() {
              count = value.length;
              widget.onSelected?.call(value);
            });
          },
          labelText: widget.labelText,
          hintText: "",
          textEditingController: textEditingController,
        ),
        Padding(
          padding: EdgeInsets.only(right: Constants.kPadding20),
          child: Align(
            alignment: Alignment.bottomRight,
            child: Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  WidgetSpan(
                    child: Text(
                      count.toString(),
                      style: TextStyle(
                        color: context.getColor(AppColor.primary_dark_grey),
                      ),
                    ),
                  ),
                  WidgetSpan(
                    child: Text(
                      "/",
                      style: TextStyle(
                        color: context.getColor(AppColor.primary_dark_grey),
                      ),
                    ),
                  ),
                  WidgetSpan(
                    child: Text(
                      widget.maxLength.toString(),
                      style: TextStyle(
                        color: context.getColor(AppColor.primary_dark_grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }
}
