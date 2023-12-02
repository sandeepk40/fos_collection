import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/colors/app_color.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
//TODO Rampal Remove const and parameterize the SearchWidget so that it can be reusable components
import "../../../allocated_accounts_constants.dart";

class SearchWidget extends StatefulWidget {
  final Function(String? searchText)? onClickSearchIcon;
  SearchWidget({Key? key, this.onClickSearchIcon}) : super(key: key);

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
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
    return Container(
      margin: const EdgeInsets.only(right: Constants.kPadding12),
      width: double.infinity,
      height: AllocatedAccountsConstants.kSize50,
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
                        key: const ValueKey(
                            AllocatedAccountsConstants.kSearchWidgetXIconKey),
                        controller: searchController,
                        maxLength: AllocatedAccountsConstants.kMaxLength15,
                        cursorColor: context.getColor(AppColor.primary_black),
                        keyboardType: TextInputType.text,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(
                              AllocatedAccountsConstants.kSearchRegXText))
                        ],
                        decoration: const InputDecoration(
                            counterText: "",
                            hintText:
                                AllocatedAccountsConstants.kSearchFieldHintText,
                            border: InputBorder.none),
                      ),
                    ),
                    ValueListenableBuilder<bool>(
                        valueListenable: isShowSearchIcon,
                        builder: (context, isSearchVisible, child) {
                        return IconButton(
                            key: const ValueKey(AllocatedAccountsConstants
                                .kSearchWidgetSearchIconKey),
                            icon: Icon(
                              isSearchVisible
                                  ? FOSIcons.search_icon
                                  : FOSIcons.cancel,
                              size: isSearchVisible
                                  ? Constants.kSize16
                                  : Constants.kSize24,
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
                              FocusManager.instance.primaryFocus?.unfocus();
                            });
                      }
                    ),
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
