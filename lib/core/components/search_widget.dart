import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";

class SearchWidget extends StatefulWidget {
  SearchWidget(
      {Key? key,
      this.searchTextMaxLength,
      this.searchFieldHintText,
      this.searchRegXText,
      this.onChanged,
      this.onClickSearchIcon})
      : super(key: key);
  final int? searchTextMaxLength;
  final String? searchFieldHintText;
  final String? searchRegXText;
  final Function(String? searchText)? onClickSearchIcon;
  final ValueChanged<String>? onChanged;

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  late TextEditingController? searchController;
  late ValueNotifier<bool> isShowSearchIcon;
  final double sizeHeight = 50;
  late FocusNode _focusNode;
  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    isShowSearchIcon = ValueNotifier<bool>(true);
    _focusNode = FocusNode();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: Constants.kPadding12),
      width: double.infinity,
      height: sizeHeight,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: Constants.kPadding12),
                decoration: BoxDecoration(
                    color: context.getColor(AppColor.primary_light_grey2),
                    borderRadius: BorderRadius.circular(Constants.kPadding12)),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const ValueKey("search_widget_x_icon"),
                        controller: searchController,
                        maxLength: widget.searchTextMaxLength,
                        cursorColor: context.getColor(AppColor.primary_black),
                        keyboardType: TextInputType.text,
                        focusNode: _focusNode,
                        autofocus: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp(widget.searchRegXText!))
                        ],
                        onChanged: (value) {
                          setState(() {
                            if(widget!=null){
                              widget.onChanged!(value);
                            }
                            // Pass the latest value to the parent widget.
                          });
                        },
                        decoration: InputDecoration(
                            counterText: "",
                            hintText: widget.searchFieldHintText ?? "",
                            border: InputBorder.none),
                      ),
                    ),
                    ValueListenableBuilder<bool>(
                        valueListenable: isShowSearchIcon,
                        builder: (context, isSearchVisible, child) {
                          return IconButton(
                              key: const ValueKey("search_widget_search_icon"),
                              icon: Icon(
                                isSearchVisible
                                    ? FOSIcons.search_icon
                                    : FOSIcons.cancel,
                                size: isSearchVisible
                                    ? Constants.kSize16
                                    : Constants.kSize24,
                                color: context
                                    .getColor(AppColor.primary_dark_grey),
                              ),
                              onPressed: () {
                                if (isShowSearchIcon.value &&
                                    searchController?.text.isNotEmpty == true) {
                                  widget.onClickSearchIcon!(
                                      searchController?.text.trim());
                                  isShowSearchIcon.value = !isSearchVisible;
                                  _focusNode.unfocus();
                                } else {
                                  isShowSearchIcon.value = !isSearchVisible;
                                  searchController?.clear();
                                  _focusNode.requestFocus();
                                }
                                // FocusManager.instance.primaryFocus?.unfocus();
                              });
                        }),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController?.dispose();
    super.dispose();
  }
}
