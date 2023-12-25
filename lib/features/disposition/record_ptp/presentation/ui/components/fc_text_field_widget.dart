import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";

int age = 0;
bool isPermanentAddressOwnershipRented = false;

class FcTextField1 extends StatefulWidget {
   FcTextField1({this.textValue ="", Key? key}) : super(key: key);
  final String textValue;

  @override
  State<FcTextField1> createState() => _FcTextField1State();
}

class _FcTextField1State extends State<FcTextField1> {
late String test;
  @override
  void initState() {
   test=widget.textValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
      child: Text(test),
    );
  }
}




//TODO - BALA - Look late variables in constructor, we should not have late in constructor
class FcTextField extends StatefulWidget {
  final String textValue;
  final String hintText;
  late String labelText;
  late String helperText;
  final String suffixHelperText;
  final Widget? trailingIcon;
  final Icon? leadingIcon;
  late IconData? helperIconData;
  late Color? helperTextColor;
  final String inputText;
  final String suffixText;
  final String prefixText;
  late bool editEnabled;
  late bool disabledBackgroundWhite;
  late bool isError;
  late bool isMandatory;
  final int? maxChars;
  final int? maxLines;
  final TextInputType keyBoardType;
  final List<TextInputFormatter>? inputFormatters;
  final Key? textFieldKey;
  final VoidCallback? onEditingComplete;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final VoidCallback? onSuffixHelperTextPress;
  final FocusNode? focusNode;
  final bool obscureText;
  final String obscuringCharacter;
  final String? jsonKey;
  final bool readOnly;
  late String? valRegex;
  late bool fieldVisibility;
  late String subtitle;
  final void Function(String)? onChanged;
  late void Function(String, bool, String)? onChangedWithError;
  late Function? onError;
  late Function(String)? reload;
  late void Function(bool)? isMandatoryChange;
  late void Function(bool)? editEnabledChange;
  late void Function(String)? textEditingControllerChange;

  FcTextField(
      {Key? key,
      this.textValue ="",
      required this.hintText,
      required this.labelText,
      this.trailingIcon,
      this.helperText = "",
      this.leadingIcon,
      this.inputText = "",
      this.editEnabled = true,
      this.isError = false,
      this.disabledBackgroundWhite = false,
      this.isMandatory = false,
      this.maxChars,
      this.suffixText = "",
      this.keyBoardType = TextInputType.text,
      this.helperIconData,
      this.suffixHelperText = "",
      this.helperTextColor,
      this.prefixText = "",
      this.textFieldKey,
      this.onEditingComplete,
      this.textInputAction = TextInputAction.next,
      this.onChanged,
      this.onChangedWithError,
      this.textCapitalization = TextCapitalization.none,
      this.onSuffixHelperTextPress,
      this.focusNode,
      this.maxLines,
      this.obscureText = false,
      this.obscuringCharacter = "*",
      this.jsonKey,
      this.isMandatoryChange,
      this.editEnabledChange,
      this.textEditingControllerChange,
      this.onError,
      this.readOnly = false,
      this.valRegex = "",
      this.subtitle = "",
      this.reload,
      this.inputFormatters})
      : super(key: key) {
    fieldVisibility = true;
  }

  @override
  State<FcTextField> createState() => _OutlinedTextFieldWidgetState();
}

class _OutlinedTextFieldWidgetState extends State<FcTextField> {
  late TextEditingController _textEditingController;
  var _visibility = true;

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController();
    _textEditingController.text = widget.textValue;
  }
  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  bool get isVisible {
    return _visibility;
  }

  @override
  Widget build(BuildContext context) {
    _textEditingController.text = widget.textValue;
    return Visibility(
      visible: isVisible,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: Constants.kPadding20,
              left: Constants.kPadding20,
              right: Constants.kPadding20,
            ),
            child: Semantics(
              label: _textEditingController.text,
              container: true,
              explicitChildNodes: true,
              child: TextField(
                enableInteractiveSelection: false,
                readOnly: widget.readOnly,
                obscureText: widget.obscureText,
                obscuringCharacter: widget.obscuringCharacter,
                textCapitalization: widget.textCapitalization,
                onChanged: (value) {
                  widget.onChanged?.call(value);
                  widget.onChangedWithError
                      ?.call(value, widget.isError, widget.helperText);
                },
                key: widget.textFieldKey,
                controller: _textEditingController,
                enabled: widget.editEnabled,
                textInputAction: widget.textInputAction,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: widget.editEnabled
                          ? context.getColor(AppColor.primary_dark_grey)
                          : widget.disabledBackgroundWhite
                              ? context.getColor(AppColor.primary_dark_grey)
                              : context
                                  .getColor(AppColor.primary_disabled_grey),
                    ),
                maxLength: widget.maxChars,
                maxLines: widget.maxLines != null ? widget.maxLines : null,
                keyboardType: widget.keyBoardType,
                onEditingComplete: widget.onEditingComplete,
                decoration: InputDecoration(
                  constraints: BoxConstraints(minHeight: Constants.height56),
                  fillColor: widget.disabledBackgroundWhite
                      ? context.getColor(AppColor.primary_white)
                      : context.getColor(AppColor.primary_light_grey2),
                  prefixIcon: widget.leadingIcon,
                  prefixIconColor: context.getColor(AppColor.primary_dark_grey),
                  suffixIcon: widget.maxLines != null && widget.maxLines == 3
                      ? Padding(
                          padding:
                              const EdgeInsets.only(top: Constants.kPadding8),
                          child: Align(
                              widthFactor: 1.0,
                              heightFactor: Constants.kSize2,
                              alignment: Alignment.topRight,
                              child: widget.trailingIcon),
                        )
                      : widget.trailingIcon,
                  suffixIconColor: context.getColor(AppColor.primary_dark_grey),
                  hintText: widget.hintText,
                  label: Container(
                    color: context.getColor(AppColor.primary_white),
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: Constants.kPadding4,
                          right: Constants.kPadding4),
                      child: widget.isMandatory
                          ? Text.rich(
                              TextSpan(
                                children: <InlineSpan>[
                                  WidgetSpan(
                                      child: Text(
                                    widget.labelText,
                                    style: TextStyle(
                                        color: widget.editEnabled
                                            ? context.getColor(
                                                AppColor.primary_dark_grey)
                                            : widget.disabledBackgroundWhite
                                                ? context.getColor(
                                                    AppColor.primary_dark_grey)
                                                : context.getColor(AppColor
                                                    .primary_disabled_grey)),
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
                          : Text.rich(
                              WidgetSpan(child: Text(widget.labelText,
                                  style: TextStyle(
                                      color: context.getColor(
                                          AppColor.primary_dark_grey))
                              ))),
                    ),
                  ),
                  hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.getColor(AppColor.primary_grey)),
                  labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: widget.editEnabled
                            ? context.getColor(AppColor.primary_dark_grey)
                            : context.getColor(AppColor.primary_disabled_grey),
                      ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: (widget.isError)
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.secondary_blue),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: (widget.isError)
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_grey),
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: widget.disabledBackgroundWhite
                          ? context.getColor(AppColor.primary_dark_grey)
                          : context.getColor(AppColor.primary_disabled_grey),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: (widget.isError)
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_grey),
                    ),
                  ),
                  suffixText: widget.suffixText,
                  suffixStyle:
                      Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.getColor(AppColor.primary_dark_grey),
                          ),
                  counterText: "",
                  prefixText:
                      widget.prefixText.isNotEmpty ? widget.prefixText : null,
                  prefixStyle: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                        color: widget.editEnabled
                            ? context.getColor(AppColor.primary_dark_grey)
                            : context.getColor(AppColor.primary_disabled_grey),
                      ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
