import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:fnc/notification_center.dart";
import "package:localization/localization.dart";

int age = 0;
bool isPermanentAddressOwnershipRented = false;

class FcTextField extends StatefulWidget {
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
  late TextEditingController textEditingController;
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
      required this.textEditingController,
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
  var _textEditingController = TextEditingController();
  var _visibility = true;
  late FocusNode _textFieldFocusNode;

  @override
  void initState() {
    super.initState();
    if (widget.focusNode != null) {
      _textFieldFocusNode = widget.focusNode!;
    } else {
      _textFieldFocusNode = FocusNode();
    }
    _textEditingController = widget.textEditingController;
    _visibility = widget.fieldVisibility;
    if (widget.isError) {
      widget.helperIconData = FOSIcons.error_icon;
    }
  }

  @override
  void dispose() {
    NotificationCenter().removeFromCacheAndUnsubscribe(
        NotificationCentreKey.coApplicantError.name);
    super.dispose();
  }

  @override
  void setState(fn) {
    // call setState only if widget is mounted to widget tree
    if (mounted) {
      super.setState(fn);
    }
  }

  bool get isVisible {
    return _visibility;
  }

  @override
  Widget build(BuildContext context) {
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
              label: widget.textEditingController.text,
              container: true,
              explicitChildNodes: true,
              child: TextField(
                enableInteractiveSelection: false,
                readOnly: widget.readOnly,
                obscureText: widget.obscureText,
                obscuringCharacter: widget.obscuringCharacter,
                focusNode: _textFieldFocusNode,
                textCapitalization: widget.textCapitalization,
                onChanged: (value) {
                  validateMandatoryField(value);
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
                              WidgetSpan(child: Text(widget.labelText))),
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
          widget.helperText.isNotEmpty || widget.suffixHelperText.isNotEmpty
              ? HelperText(
                  helperText:
                      (widget.helperText.isNotEmpty) ? widget.helperText : "",
                  helperIconData: (widget.helperIconData != null)
                      ? widget.helperIconData
                      : widget.helperIconData,
                  isError: (widget.isError == false) ? false : widget.isError,
                  suffixHelperText: widget.suffixHelperText,
                  helperTextColor: widget.helperTextColor,
                  onSuffixHelperTextPress: widget.onSuffixHelperTextPress,
                )
              : SizedBox.shrink()
        ],
      ),
    );
  }

  void validateMandatoryField(String value) {
    setState(() {
      if (value.isEmpty && widget.isMandatory) {
        widget.isError = true;
        widget.helperText = getTranslated(context, "this_field_is_required");
        widget.helperIconData = FOSIcons.error_icon;
      } else {
        widget.isError = false;
        widget.helperText = "";
        widget.helperIconData = null;
      }
    });
  }
}

class HelperText extends StatefulWidget {
  final IconData? helperIconData;
  final String helperText;
  final String suffixHelperText;
  final bool isError;
  final Color? helperTextColor;
  final VoidCallback? onSuffixHelperTextPress;

  const HelperText({
    super.key,
    this.helperIconData,
    required this.helperText,
    this.isError = false,
    this.suffixHelperText = "",
    this.helperTextColor,
    this.onSuffixHelperTextPress,
  });

  @override
  State<HelperText> createState() => _HelperTextState();
}

class _HelperTextState extends State<HelperText> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: Constants.kPadding20, top: 2),
      child: Row(
        children: [
          widget.helperIconData != null
              ? Padding(
                  padding: const EdgeInsets.only(
                    left: Constants.kPadding4,
                    top: 2.0,
                  ),
                  child: Icon(
                    widget.helperIconData,
                    color: widget.isError
                        ? context.getColor(AppColor.dark_error_red)
                        : context.getColor(AppColor.secondary_green),
                    size: Constants.kSize12,
                  ),
                )
              : Container(),
          Expanded(
            child: Padding(
              padding: widget.helperIconData != null
                  ? EdgeInsets.only(left: Constants.kPadding12)
                  : EdgeInsets.only(),
              child: Text(
                widget.helperText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: widget.isError
                          ? context.getColor(AppColor.dark_error_red)
                          : widget.helperTextColor != null
                              ? widget.helperTextColor
                              : context.getColor(AppColor.primary_dark_grey),
                    ),
              ),
            ),
          ),
          // widget.suffixHelperText.isNotEmpty ? Spacer() : SizedBox.shrink(),
          widget.suffixHelperText.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(right: Constants.kPadding20),
                  child: TextButton(
                    onPressed: widget.onSuffixHelperTextPress,
                    style: TextButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                    ),
                    child: Text(
                      widget.suffixHelperText,
                      style: TextStyle(
                        fontSize: Constants.kSize12,
                      ),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }
}
