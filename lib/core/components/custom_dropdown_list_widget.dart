import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class CustomDropDownListWidget extends StatelessWidget {
  const CustomDropDownListWidget(
      {Key? key,
      required this.dropDownValues,
      this.helperText = "",
      this.valueText = "",
      required this.hintText,
      this.isMandatoryField = false,
      this.hasError = false,
      required this.onDropdownValueChange})
      : super(key: key);
  final List<DropDownItem> dropDownValues;
  final String helperText;
  final String? valueText;
  final String hintText;
  final bool isMandatoryField;
  final bool hasError;
  final Function(String selectedValue) onDropdownValueChange;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onDropdownValueChange(""),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: Constants.kPadding20,
              left: Constants.kPadding20,
              right: Constants.kPadding20,
            ),
            child: InputDecorator(
              decoration: InputDecoration(
                  label: helperText.isNotEmpty
                      ? Container(
                          color: context.getColor(AppColor.primary_white),
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: Constants.kPadding4,
                                right: Constants.kPadding4),
                            child: _LabelText(
                                text: helperText ?? "",
                                isRequired: isMandatoryField),
                          ),
                        )
                      : IgnorePointer(),
                  constraints: BoxConstraints(minHeight: Constants.height56),
                  fillColor: context.getColor(AppColor.primary_white),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(Constants.kBorderRadius4),
                    borderSide: BorderSide(
                      color: hasError
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_dark_grey),
                    ),
                  ),
                  suffixIcon: Icon(
                    FOSIcons.drop_down_down_arrow,
                    size: Constants.kSize24,
                    color: context.getColor(AppColor.primary_dark_grey),
                    //  ),
                  )),
              child: (valueText?.isNotEmpty ?? false)
                  ? Text(valueText ?? "",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: context.getColor(AppColor.primary_dark_grey),
                          ))
                  : _LabelText(text: hintText, isRequired: isMandatoryField),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabelText extends StatelessWidget {
  const _LabelText({Key? key, this.text = "", this.isRequired = false})
      : super(key: key);
  final String text;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          WidgetSpan(
              child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: context.getColor(AppColor.primary_dark_grey),
                ),
          )),
          if (isRequired)
            WidgetSpan(
              child: Text(
                "*",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.getColor(AppColor.primary_red),
                    ),
              ),
            )
        ],
      ),
    );
  }
}

class DropDownItem {
  const DropDownItem({this.itemValue = "", required this.itemText});
  final String itemValue;
  final String itemText;
}

class DropDownField extends StatelessWidget {
  DropDownField(
      {Key? key,
      required this.dropDownItem,
      this.selectedValue = "",
      this.dropdownValueChangeNotifier, // = ValueNotifier<DropDownItem>(DropDownItem(itemText: "")),
      required this.onDropdownItemSelection})
      : super(key: key);

  final DropDownItem dropDownItem;
  final String? selectedValue;
  final ValueNotifier<DropDownItem>? dropdownValueChangeNotifier;
  final Function(DropDownItem selectedItem) onDropdownItemSelection;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        dropdownValueChangeNotifier?.value = dropDownItem;
        onDropdownItemSelection(dropDownItem);
      },
      child: Container(
        color: selectedValue == dropDownItem.itemText
            ? context.getColor(AppColor.primary_light_grey1)
            : Colors.transparent,
        padding: EdgeInsets.symmetric(
            horizontal: Constants.kSize16, vertical: Constants.kSize16),
        child: Row(
          children: [
            Flexible(
              child: Text(
                dropDownItem.itemText,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: context.getColor(AppColor.primary_dark_grey)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DropdownOptions extends StatelessWidget {
  const DropdownOptions(
      {Key? key,
      required this.dropDownValues,
      this.selectedValue,
      this.dropdownValueChangeNotifier,
      required this.yPosition,
      required this.onDropdownItemSelection})
      : super(key: key);
  final List<DropDownItem> dropDownValues;
  final double yPosition;
  final String? selectedValue;
  final ValueNotifier<DropDownItem>? dropdownValueChangeNotifier;
  final Function(DropDownItem selectedItem) onDropdownItemSelection;

  double _getListContainerHeight(double yPosition, Size deviseSize) {
    double bottomDifference =
        deviseSize.height - yPosition;
    double maxHeight = 200;
    if (bottomDifference < 190) {
      maxHeight = 100;
    } else if (bottomDifference < 230) {
      maxHeight = 150;
    }
    return maxHeight;
  }

  @override
  Widget build(BuildContext context) {
    double optionListHeight =
        _getListContainerHeight(yPosition, MediaQuery.of(context).size);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: context
                      .getColor(AppColor.primary_shadow_black)
                      .withOpacity(0.16),
                  blurRadius: 10,
                  offset: Offset(0, 0)),
            ],
          ),
          child: Card(
            //margin: EdgeInsets.all(0),
            color: context.getColor(AppColor.primary_white),
            shape: RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(
                  Radius.circular(Constants.kBorderRadius4)),
            ),
            child: Container(
              constraints: BoxConstraints(
                maxHeight: optionListHeight,
              ),
              child: MediaQuery.removePadding(
                  removeTop: true,
                  removeBottom: true,
                  context: context,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: dropDownValues.length,
                    itemBuilder: (BuildContext context, int index) {
                      return DropDownField(
                          dropDownItem: dropDownValues[index],
                          selectedValue: selectedValue,
                          dropdownValueChangeNotifier:
                              dropdownValueChangeNotifier,
                          onDropdownItemSelection: onDropdownItemSelection);
                    },
                  )),
            ),
          ),
        ),
      ],
    );
  }
}
