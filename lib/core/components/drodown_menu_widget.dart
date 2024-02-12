import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class DropdownMenuWidget<T> extends StatelessWidget {
  const DropdownMenuWidget(
      {Key? key,
      required this.dropdownItems,
      this.selectedItem,
      this.hintText = "",
      this.isMandatory = false,
      this.hasError = false,
      this.errorText = "",
      this.width,
      this.errorIcon,
      this.enable = true,
      this.enableSearch = false,
      required this.onSelected})
      : super(key: key);
  final List<T> dropdownItems;
  final T? selectedItem;
  final String? hintText;
  final bool isMandatory;
  final bool hasError;
  final String? errorText;
  final double? width;
  final IconData? errorIcon;
  final bool enableSearch;
  final bool enable;
  final Function(T selectedValue) onSelected;
  @override
  Widget build(BuildContext context) {
    return _DropdownWidget(
        dropdownItems: dropdownItems,
        hintText: hintText,
        selectedItem: selectedItem,
        isMandatory: isMandatory,
        hasError: hasError,
        errorText: errorText,
        width: width,
        errorIcon: errorIcon,
        enable: enable,
        enableSearch: enableSearch,
        onSelected: onSelected);
  }
}

class _DropdownWidget<T> extends StatefulWidget {
  const _DropdownWidget(
      {Key? key,
      required this.dropdownItems,
      this.selectedItem,
      this.hintText = "",
      this.isMandatory = false,
      this.hasError = false,
      this.errorText = "",
      this.width,
      this.errorIcon,
      this.enable = true,
      this.enableSearch = false,
      required this.onSelected})
      : super(key: key);
  final List<T> dropdownItems;
  final T? selectedItem;
  final String? hintText;
  final bool isMandatory;
  final bool hasError;
  final String? errorText;
  final double? width;
  final IconData? errorIcon;
  final bool enableSearch;
  final bool enable;
  final Function(T selectedValue) onSelected;

  @override
  State<_DropdownWidget<T>> createState() => _DropdownWidgetState<T>();
}

class _DropdownWidgetState<T> extends State<_DropdownWidget<T>> {
  late bool isExpanded;

  @override
  void initState() {
    super.initState();
    isExpanded = false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: FocusScope(
            onFocusChange: (enabled) {
              if (enabled) {
                FocusScope.of(context).unfocus();
              }
            },
            child: DropdownMenu<T>(
              key: ValueKey(Object.hashAll(widget.dropdownItems)),
              enabled: widget.enable,
              width: widget.width ??
                  MediaQuery.of(context).size.width -
                      72, //72- is to align with screen, pass the width from ui
              inputDecorationTheme: InputDecorationTheme(
                filled: !widget.enable,
                fillColor: context.getColor(AppColor.primary_light_grey2),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: context.getColor(AppColor.primary_disabled_grey)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: widget.hasError
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_dark_grey)),
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: widget.hasError
                          ? context.getColor(AppColor.dark_error_red)
                          : context.getColor(AppColor.primary_dark_grey)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: context.getColor(AppColor.primary_dark_grey)),
                ),
              ),
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: !widget.enable
                        ? context.getColor(AppColor.primary_disabled_grey)
                        : context.getColor(AppColor.primary_dark_grey),
                  ),
              trailingIcon: Icon(
                FOSIcons.drop_down_down_arrow,
                //size: Constants.kSize24,
                color: context.getColor(AppColor.primary_dark_grey),
              ),
              //TODO widget.selectedItem!= null ? widget.selectedItem : widget.hintText
              initialSelection: widget.selectedItem ?? widget.hintText as T,
              onSelected: (T? value) {
                widget.onSelected(value!);
                // setState(() {
                //   isExpanded= !isExpanded;
                // });
              },
              label: (widget.hintText != null)
                  ? _LabelTextWidget(
                      text: widget.hintText!,
                      isRequired: widget.isMandatory,
                      isEnabled: widget.enable,
                    )
                  : null,
              dropdownMenuEntries:
                  widget.dropdownItems.map<DropdownMenuEntry<T>>((T item) {
                return DropdownMenuEntry<T>(
                  value: item,
                  label: item.toString(),
                  style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.resolveWith<Color?>(
                        (Set<MaterialState> states) {
                      return context.getColor(AppColor.primary_dark_grey);
                    }),
                    textStyle: MaterialStateProperty.resolveWith<TextStyle?>(
                      (Set<MaterialState> states) {
                        return Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              color: context
                                  .getColor(AppColor.primary_light_grey1)
                                  .withAlpha(1),
                            );
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        widget.hasError
            ? Padding(
                padding: const EdgeInsets.only(
                  left: Constants.kPadding20,
                ),
                child: _ErrorTextWidget(
                  errorText: widget.errorText ?? "",
                  errorIcon: widget.errorIcon,
                ),
              )
            : IgnorePointer()
      ],
    );
  }
}

class _LabelTextWidget extends StatelessWidget {
  const _LabelTextWidget(
      {Key? key,
      this.text = "",
      this.isRequired = false,
      this.isEnabled = true})
      : super(key: key);
  final String text;
  final bool isRequired;
  final bool isEnabled;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          WidgetSpan(
              child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isEnabled
                      ? context.getColor(AppColor.primary_dark_grey)
                      : context.getColor(AppColor.primary_disabled_grey),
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

class _ErrorTextWidget extends StatelessWidget {
  const _ErrorTextWidget({Key? key, required this.errorText, this.errorIcon})
      : super(key: key);
  final String errorText;
  final IconData? errorIcon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: Constants.kPadding2),
      child: Row(
        children: [
          errorIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(
                    left: Constants.kPadding4,
                    top: 2.0,
                  ),
                  child: Icon(
                    errorIcon,
                    color: context.getColor(AppColor.dark_error_red),
                    size: Constants.kSize12,
                  ),
                )
              : IgnorePointer(),
          Expanded(
            child: Padding(
              padding: errorIcon != null
                  ? EdgeInsets.only(left: Constants.kPadding12)
                  : EdgeInsets.only(),
              child: Text(
                errorText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: context.getColor(AppColor.dark_error_red),
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
