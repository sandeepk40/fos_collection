import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:dls/colors/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';

class SearchWidget extends StatefulWidget {
  final Function? onClickSearchIcon;
  final TextEditingController? searchTextController;
  bool? isClearText;
  SearchWidget(
      {Key? key,
      this.searchTextController,
      this.onClickSearchIcon,
      this.isClearText = true})
      : super(key: key);

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  @override
  void initState() {
    super.initState();
    widget.searchTextController?.addListener(() {
      if (widget.isClearText! ||
          (widget.searchTextController?.text.isEmpty == true)) {
        widget.isClearText = true;
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: Constants.kPadding12),
      width: double.infinity,
      height: AllocatedAccountsConstants.kSize50,
      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                        key: const ValueKey(AllocatedAccountsConstants.kSearchWidgetXIconKey),
                        controller: widget.searchTextController,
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
                    IconButton(
                      key: const ValueKey(AllocatedAccountsConstants.kSearchWidgetSearchIconKey),
                        icon: Icon(
                          widget.isClearText! ||
                                  (widget.searchTextController?.text.isEmpty ==
                                      true)
                              ? FOSIcons.search_icon
                              : FOSIcons.cancel,
                          size: widget.isClearText! ||
                                  (widget.searchTextController?.text.isEmpty ==
                                      true)
                              ? Constants.kSize16
                              : Constants.kSize24,
                          color: context.getColor(AppColor.primary_dark_grey),
                        ),
                        onPressed: () {
                          if (widget.isClearText! &&
                              widget.searchTextController?.text.isNotEmpty ==
                                  true) {
                            widget.onClickSearchIcon!();
                            widget.isClearText = false;
                          } else {
                            widget.isClearText = true;
                            widget.searchTextController?.clear();
                          }
                          setState(() {});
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
  void setState(VoidCallback fn) {
    if (!mounted) return;
    super.setState(fn);
  }
}
