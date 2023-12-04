import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";

class TextAreaWithCharacterCountWidget extends StatefulWidget {
  final TextEditingController? textEditingController;
  final int? maxLength;
  final int maxLines;
  final String labelText;
  final bool isMandatory;
  final List<TextInputFormatter>? inputFormat;
  final Function(String)? onSelected;

    TextAreaWithCharacterCountWidget(
      {Key? key,
      this.onSelected,
      this.maxLength,
      this.maxLines = 0,
      this.textEditingController,
      this.labelText = "",
      this.isMandatory = false,
      this.inputFormat})
      : super(key: key);

  @override
  State<TextAreaWithCharacterCountWidget> createState() =>
      TextAreaWithCharacterCountWidgetState();
}

class TextAreaWithCharacterCountWidgetState
    extends State<TextAreaWithCharacterCountWidget> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OutlinedTextFieldWidget(
          inputFormatters: widget.inputFormat != null ? widget.inputFormat : [],
          isMandatory: widget.isMandatory!,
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
          textEditingController: widget.textEditingController!,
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
}
