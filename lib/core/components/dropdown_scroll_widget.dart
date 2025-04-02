import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/drop_down/custom_drop_down_widget.dart";
import "package:dls/widgets/steppers/models/step_field_model.dart";
import "package:flutter/material.dart";

class DropdownScrollWidget extends StatefulWidget {
  late List<String> dropdownItems;
  final String labelText;
  late bool isMandatory;
  late bool isEditable;
  final bool? isRemoveFloatingOverlay;
  final void Function(String?) onDropDownSelection;
  late void Function()? isMandatoryChange;
  late void Function()? isEditableChange;
  final void Function(List<String>)? onPincodeAndAddressChange;
  final void Function(List<String>)? onOptionsUpdate;
  final Function? apiCallback;
  late String _selectedItem;
  late String helperText;
  late bool isError;
  final Color? helperTextColor;
  late IconData? helperIconData;
  final String suffixHelperText;
  final VoidCallback? onSuffixHelperTextPress;
  DropdownScrollWidget({
    Key? key,
    required this.dropdownItems,
    required String selectedItem,
    required this.labelText,
    this.isMandatory = false,
    this.isRemoveFloatingOverlay = false,
    required this.isEditable,
    required this.onDropDownSelection,
    this.isMandatoryChange,
    this.isEditableChange,
    this.onPincodeAndAddressChange,
    this.onOptionsUpdate,
    this.apiCallback,
    this.helperText = "",
    this.suffixHelperText = "",
    this.helperTextColor,
    this.helperIconData,
    this.isError = false,
    this.onSuffixHelperTextPress,
  }) {
    _selectedItem = selectedItem;
  }

  @override
  State<DropdownScrollWidget> createState() => _DropdownScrollWidgetState();
}

class _DropdownScrollWidgetState extends State<DropdownScrollWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            CustomDropDown(
              // key: Key(widget.key),
              labelText: widget.labelText,
              isError: widget.isError,
              options: _getOptionList(),
              isEditable: widget.isEditable,
              isMandatory: widget.isMandatory,
              isRemoveFloatingOverlay: widget.isRemoveFloatingOverlay,
              textEditingController: TextEditingController(
                  text: widget._selectedItem != "null" &&
                          widget._selectedItem.isNotEmpty
                      ? (getOptionValue(widget._selectedItem).isNotEmpty
                          ? getOptionValue(widget._selectedItem)
                          : "Select")
                      : "Select"),
              onDropDownSelection: widget.isEditable
                  ? (String? selectedItem) async {
                      setState(() {
                        widget._selectedItem =
                            selectedItem != null ? selectedItem : "";
                        if (selectedItem != null) {
                          widget.onDropDownSelection(selectedItem);
                        }
                      });
                    }
                  : null,
              onDropdownOverlayDismiss: () {},
            ),
            widget.helperText.isNotEmpty || widget.suffixHelperText.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(
                      left: Constants.kPadding20,
                    ),
                    child: HelperText(
                      helperText: widget.helperText,
                      helperIconData: widget.helperIconData,
                      isError: widget.isError,
                      suffixHelperText: widget.suffixHelperText,
                      helperTextColor: widget.helperTextColor,
                      onSuffixHelperTextPress: widget.onSuffixHelperTextPress,
                    ),
                  )
                : SizedBox.shrink()
          ],
        ),
      ],
    );
  }

  Text getHintText() {
    String hintText = "";

    hintText = "Enter ${widget.labelText}";

    return Text(
      hintText,
      style: Theme.of(context)
          .textTheme
          .titleMedium
          ?.copyWith(color: context.getColor(AppColor.primary_grey)),
    );
  }

  List<String> _getOptionList() {
    return widget.dropdownItems.map((String item) {
      return getOptionValue(item);
    }).toList();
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
      padding: EdgeInsets.only(top: Constants.kPadding2),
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
