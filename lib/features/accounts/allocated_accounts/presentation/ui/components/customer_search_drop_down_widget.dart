import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/extensions/context_extensions.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../common/account_search/bloc/accounts_search_bloc.dart";

class CustomerSearchDropDownWidget extends StatefulWidget {
  /// A default list of values that can be used for an initial list of elements to select from
  final List? initialList;

  /// A string used for display of the selectable elements
  final String? label;

  /// The value selected on tap of an element within the list
  final Function? getSelectedValue;

  /// Used for customizing the display of the TextField
  final InputDecoration? decoration;

  /// Used for customizing the style of the text within the TextField
  final TextStyle? textStyle;

  /// Used for customizing the scrollbar for the scrollable results
  final ScrollbarDecoration? scrollbarDecoration;

  /// The minimum length of characters to be entered into the TextField before executing a search
  final int minStringLength;

  /// The number of matched items that are viewable in results
  final int itemsInView;

  /// On change event
  final Function(String)? onChange;

  /// On Select event
  final Function(AllocatedAccountEntity)? onSelect;

  /// On Select event
  final Function()? onUpdate;

  /// On Clear event
  final Function? onClear;

  final int? searchTextMaxLength;
  final String? searchFieldHintText;
  final String? searchRegXText;
  final Function(String? searchText)? onClickSearchIcon;

  /// Creates a TextFieldSearch for displaying selected elements and retrieving a selected element
  const CustomerSearchDropDownWidget({
    Key? key,
    required this.initialList,
    required this.searchTextMaxLength,
    this.searchFieldHintText,
    this.searchRegXText,
    this.onClickSearchIcon,
    this.label,
    this.textStyle,
    this.getSelectedValue,
    this.decoration,
    this.scrollbarDecoration,
    this.itemsInView = 3,
    this.minStringLength = 2,
    this.onChange,
    this.onUpdate,
    this.onSelect,
    this.onClear,
  }) : super(key: key);

  @override
  State<CustomerSearchDropDownWidget> createState() => _TextFieldSearchState();
}

class _TextFieldSearchState extends State<CustomerSearchDropDownWidget> {
  final FocusNode _focusNode = FocusNode();
  late OverlayEntry _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  List filteredList = <dynamic>[];
  bool loading = false;
  static const itemHeight = 55;
  bool? itemsFound;
  late ScrollController _scrollController;
  late TextEditingController controller;
  late ValueNotifier<bool> isShowSearchIcon;
  bool _wasEmpty = false;
  final double sizeHeight = 50;
  void resetList() {
    List tempList = <dynamic>[];
    setState(() {
      // after loop is done, set the filteredList state from the tempList
      filteredList = tempList;
      loading = false;
    });
    // mark that the overlay widget needs to be rebuilt
    _overlayEntry.markNeedsBuild();
  }

  void setLoading() {
    if (!loading) {
      setState(() {
        loading = true;
      });
    }
  }

  void resetState(List tempList) {
    setState(() {
      // after loop is done, set the filteredList state from the tempList
      filteredList = tempList;
      loading = false;
      // if no items are found, add message none found
      itemsFound =
          tempList.isEmpty && controller.text.isNotEmpty ? false : true;
    });
    // mark that the overlay widget needs to be rebuilt so results can show
    _overlayEntry.markNeedsBuild();
  }

  void updateGetItems() {
    // mark that the overlay widget needs to be rebuilt
    // so loader can show
    _overlayEntry.markNeedsBuild();
    if (controller.text.length > widget.minStringLength) {
      setLoading();
    } else {
      // reset the list if we ever have less than 2 characters
      resetList();
    }
  }

  void updateList(List<AllocatedAccountEntity> listAccounts) {
    setLoading();
    // set the filtered list using the initial list
    //filteredList = widget.initialList;
    filteredList = listAccounts;

    // create an empty temp list
    List tempList = <dynamic>[];
    // loop through each item in filtered items
    for (int i = 0; i < filteredList.length; i++) {
      if (filteredList[i] is AllocatedAccountEntity) {
        filteredList[i]
            .accountName
            .toLowerCase()
            .contains(controller.text.toLowerCase());
        tempList.add(filteredList[i]);
      }
    }
    // helper function to set tempList and other state props
    resetState(tempList);
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    controller = TextEditingController();
    isShowSearchIcon = ValueNotifier<bool>(true);

    if (widget.scrollbarDecoration?.controller != null) {
      _scrollController = widget.scrollbarDecoration!.controller;
    }

    // throw error if we don't have an initial list or a future
    if (widget.initialList == null) {
      throw ("Error: Missing required initial list or future that returns list");
    }

    // add event listener to the focus node and only give an overlay if an entry
    // has focus and insert the overlay into Overlay context otherwise remove it
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _overlayEntry = _createOverlayEntry();
        Overlay.of(context).insert(_overlayEntry);
      } else {
        _overlayEntry.remove();
        // check to see if itemsFound is false, if it is clear the input
        // check to see if we are currently loading items when keyboard exists, and clear the input
        if (itemsFound == false || loading == true) {
          // reset the list so it's empty and not visible
          resetList();
          controller.clear();
        }
        // if we have a list of items, make sure the text input matches one of them
        // if not, clear the input
        if (filteredList.isNotEmpty) {
          bool textMatchesItem = false;
          if (widget.getSelectedValue != null) {
            // try to match the label against what is set on controller
            textMatchesItem =
                filteredList.any((item) => item.label == controller.text);
          } else {
            textMatchesItem = filteredList.contains(controller.text);
          }
          if (textMatchesItem == false) controller.clear();
          resetList();
        }
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  ListView _listViewBuilder(buildcontext) {
    if (itemsFound == false) {
      return ListView(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        controller: _scrollController,
        children: <Widget>[
          GestureDetector(
            onTap: () {
              // clear the text field controller to reset it
              controller.clear();
              setState(() {
                itemsFound = false;
              });
              // reset the list so it's empty and not visible
              resetList();
              // remove the focus node so we aren't editing the text
              FocusScope.of(buildcontext).unfocus();
            },
            child: ListTile(
              title: Text(context
                  .dispositionAndDepositionLocalization.noSearchFoundText),
              trailing: Icon(Icons.cancel),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      controller: _scrollController,
      itemCount: filteredList.length,
      itemBuilder: (context, i) {
        return GestureDetector(
            key: ValueKey("search_list_detector_$i"),
            onTap: () {
              // set the controller value to what was selected
              setState(() {
                controller.clear();
                AllocatedAccountEntity allocatedAccountEntity = filteredList[i];
                widget.onSelect?.call(allocatedAccountEntity);
              });
              // reset the list so it's empty and not visible
              resetList();
              // remove the focus node so we aren't editing the text
              FocusScope.of(context).unfocus();
            },
            child: ListTile(
                title: widget.getSelectedValue != null
                    ? Text(filteredList[i].label)
                    : Text(filteredList[i].accountName)));
      },
      padding: EdgeInsets.zero,
      shrinkWrap: true,
    );
  }

  /// A default loading indicator to display when executing a Future
  Widget _loadingIndicator() {
    return Container(
      width: 50,
      height: 50,
      child: Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.secondary),
        ),
      ),
    );
  }

  Widget decoratedScrollbar(child) {
    if (widget.scrollbarDecoration is ScrollbarDecoration) {
      return Theme(
        data: Theme.of(context)
            .copyWith(scrollbarTheme: widget.scrollbarDecoration!.theme),
        child: Scrollbar(child: child, controller: _scrollController),
      );
    }

    return Scrollbar(child: child);
  }

  Widget? _listViewContainer(context) {
    if (itemsFound == true && filteredList.isNotEmpty ||
        itemsFound == false && controller.text.isNotEmpty) {
      return Container(
          height: calculateHeight().toDouble(),
          child: decoratedScrollbar(_listViewBuilder(context)));
    }
    return null;
  }

  int heightByLength(int length) {
    return itemHeight * length;
  }

  int calculateHeight() {
    if (filteredList.length > 1) {
      if (widget.itemsInView <= filteredList.length) {
        return heightByLength(widget.itemsInView);
      }

      return heightByLength(filteredList.length);
    }

    return itemHeight;
  }

  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    Size overlaySize = renderBox.size;
    Size screenSize = MediaQuery.of(context).size;
    double screenWidth = screenSize.width;
    return OverlayEntry(
        builder: (context) => Positioned(
              width: overlaySize.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0.0, overlaySize.height + 5.0),
                child: Material(
                  elevation: 4.0,
                  child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: screenWidth,
                        maxWidth: screenWidth,
                        maxHeight: calculateHeight().toDouble(),
                      ),
                      child: loading
                          ? _loadingIndicator()
                          : _listViewContainer(context)),
                ),
              ),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountsSearchBloc, AccountsSearchDataState>(
      listener: (context, state) {
        if (state.status == AccountsSearchStatus.onSearchsuccess) {
          setState(() {
            updateList(state.listAccounts);
          });
        } else if (state.status == AccountsSearchStatus.failure) {
          context.showSnackBarView(kFailedText);
        }
      },
      builder: (context, state) {
        return CompositedTransformTarget(
            link: _layerLink,
            child: Container(
              margin: const EdgeInsets.only(right: Constants.kPadding12),
              width: double.infinity,
              height: sizeHeight,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        padding:
                            const EdgeInsets.only(left: Constants.kPadding12),
                        decoration: BoxDecoration(
                            color:
                                context.getColor(AppColor.primary_light_grey2),
                            borderRadius:
                                BorderRadius.circular(Constants.kPadding12)),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                key: const ValueKey("search_widget_x_icon"),
                                controller: controller,
                                maxLength: widget.searchTextMaxLength,
                                cursorColor:
                                    context.getColor(AppColor.primary_black),
                                keyboardType: TextInputType.text,
                                focusNode: _focusNode,
                                autofocus: true,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(widget.searchRegXText!))
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    if ((value).length >= kSearchTextLength3 &&
                                        CommonUtils.containsOnlyChars(value)) {
                                      _wasEmpty = true;
                                      widget.onChange?.call(value);
                                    } else if (_wasEmpty &&
                                        (value).length == kSearchTextLength2 &&
                                        (value).length == kSearchTextLength1 &&
                                        CommonUtils.containsOnlyChars(value)) {
                                      updateList([]);
                                    } else if (value.isEmpty) {
                                      _wasEmpty = false;
                                      updateList([]);
                                    }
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
                                      key: const ValueKey(
                                          "search_widget_search_icon"),
                                      icon: Icon(
                                        isSearchVisible
                                            ? FOSIcons.search_icon
                                            : FOSIcons.cancel,
                                        size: isSearchVisible
                                            ? Constants.kSize16
                                            : Constants.kSize24,
                                        color: context.getColor(
                                            AppColor.primary_dark_grey),
                                      ),
                                      onPressed: () {
                                        if (isShowSearchIcon.value &&
                                            controller.text.isNotEmpty ==
                                                true) {
                                          widget.onClickSearchIcon!(
                                              controller.text.trim());
                                          isShowSearchIcon.value =
                                              !isSearchVisible;
                                          _focusNode.unfocus();
                                        } else {
                                          isShowSearchIcon.value =
                                              !isSearchVisible;
                                          controller.clear();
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
            ));
      },
    );
  }
}

class ScrollbarDecoration {
  const ScrollbarDecoration({
    required this.controller,
    required this.theme,
  });

  /// {@macro flutter.widgets.Scrollbar.controller}
  final ScrollController controller;

  /// {@macro flutter.widgets.ScrollbarThemeData}
  final ScrollbarThemeData theme;
}
