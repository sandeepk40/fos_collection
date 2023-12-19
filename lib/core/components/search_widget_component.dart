import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";

import "../constants/app_constants.dart";

class SearchWidgetComponent extends StatefulWidget {
  final Function(String? searchText)? onClickSearchIcon;
  final String label;
  final String hint;
  final bool isDisbaleSearch;
  final bool isOutLinedSearchBox;
  final String hpaNumber;

  SearchWidgetComponent(
      {Key? key,
      this.onClickSearchIcon,
      this.label = "",
      this.hint = "",
      this.isDisbaleSearch = false,
      this.hpaNumber = "",
      this.isOutLinedSearchBox = false})
      : super(key: key);

  @override
  State<SearchWidgetComponent> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidgetComponent> {
  late TextEditingController? searchController;
  late ValueNotifier<bool> isShowSearchIcon;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    isShowSearchIcon = ValueNotifier<bool>(true);
  }

  @override
  Widget build(BuildContext context) {
    searchController?.text = widget.hpaNumber;
    return !widget.isOutLinedSearchBox
        ? Container(
            margin: const EdgeInsets.only(right: Constants.kPadding12),
            width: double.infinity,
            height: AllocatedAccountsConstants.kSize50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding:
                          const EdgeInsets.only(left: Constants.kPadding12),
                      decoration: BoxDecoration(
                          color: context.getColor(AppColor.primary_light_grey2),
                          borderRadius:
                              BorderRadius.circular(Constants.kPadding12)),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              key: const ValueKey(AllocatedAccountsConstants
                                  .kSearchWidgetXIconKey),
                              controller: searchController,
                              maxLength:
                                  AllocatedAccountsConstants.kMaxLength15,
                              cursorColor:
                                  context.getColor(AppColor.primary_black),
                              keyboardType: TextInputType.text,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(
                                    AllocatedAccountsConstants.kSearchRegXText))
                              ],
                              decoration: InputDecoration(
                                  counterText: "",
                                  hintText: AllocatedAccountsConstants
                                      .kSearchFieldHintText,
                                  border: InputBorder.none),
                            ),
                          ),
                          ValueListenableBuilder<bool>(
                              valueListenable: isShowSearchIcon,
                              builder: (context, isSearchVisible, child) {
                                return IconButton(
                                    key: const ValueKey(
                                        AllocatedAccountsConstants
                                            .kSearchWidgetSearchIconKey),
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
                                          searchController?.text.isNotEmpty ==
                                              true) {
                                        widget.onClickSearchIcon!(
                                            searchController?.text.trim());
                                        isShowSearchIcon.value =
                                            !isSearchVisible;
                                      } else {
                                        isShowSearchIcon.value =
                                            !isSearchVisible;
                                        searchController?.clear();
                                      }
                                    });
                              }),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        : OutlinedTextFieldWidget(
            maxChars: kMaxLength15,
            isMandatory: true,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(kSearchRegXText))
            ],
            labelText: widget.label ?? "",
            hintText: widget.hint ?? "",
            onChanged: (value) {
              if (value.isEmpty) {
                isShowSearchIcon.value = true;
                searchController?.clear();
              }
            },
            editEnabled: widget.isDisbaleSearch == false ? true : false,
            textEditingController: searchController!,
            trailingIcon: widget.isDisbaleSearch == false
                ? ValueListenableBuilder<bool>(
                    valueListenable: isShowSearchIcon,
                    builder: (context, isSearchVisible, child) {
                      return IconButton(
                          key: const ValueKey(AllocatedAccountsConstants
                              .kSearchWidgetSearchIconKey),
                          icon: Icon(
                            isSearchVisible
                                ? FOSIcons.search_icon
                                : FOSIcons.close,
                            size: isSearchVisible
                                ? Constants.kSize16
                                : Constants.kSize20,
                            color: context.getColor(AppColor.primary_dark_grey),
                          ),
                          onPressed: () {
                            if (isShowSearchIcon.value &&
                                searchController?.text.isNotEmpty == true) {
                              widget.onClickSearchIcon!(
                                  searchController?.text.trim());
                              isShowSearchIcon.value = !isSearchVisible;
                            } else {
                              isShowSearchIcon.value = !isSearchVisible;
                              searchController?.clear();
                            }
                          });
                    })
                : Icon(
                    FOSIcons.close,
                    size: Constants.kSize18,
                    color: context.getColor(AppColor.primary_dark_grey),
                    semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
                  ),
          );
  }

  @override
  void dispose() {
    searchController?.dispose();
    super.dispose();
  }
}
