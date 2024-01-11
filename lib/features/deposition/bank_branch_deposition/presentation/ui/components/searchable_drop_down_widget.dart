import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "dart:async";

import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";

class TextFieldSearch extends StatefulWidget {
  /// A default list of values that can be used for an initial list of elements to select from
  final List? initialList;

  /// A string used for display of the selectable elements
  final String label;

  final String hintText;

  /// A controller for an editable text field
  final TextEditingController controller;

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
  final Function(int)? onSelect;

  /// On Clear event
  final Function? onClear;

  /// Creates a TextFieldSearch for displaying selected elements and retrieving a selected element
  const TextFieldSearch({
    Key? key,
    this.initialList,
    required this.label,
    required this.hintText,
    required this.controller,
    this.textStyle,
    this.getSelectedValue,
    this.decoration,
    this.scrollbarDecoration,
    this.itemsInView = 3,
    this.minStringLength = 2,
    this.onChange,
    this.onSelect,
    this.onClear,
  }) : super(key: key);

  @override
  _TextFieldSearchState createState() => _TextFieldSearchState();
}

class _TextFieldSearchState extends State<TextFieldSearch> {
  final FocusNode _focusNode = FocusNode();
  late OverlayEntry _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  List? filteredList = <dynamic>[];
  bool loading = false;
  final _debouncer = Debouncer(milliseconds: 1);
  static const itemHeight = 55;
  bool? itemsFound;
  ScrollController _scrollController = ScrollController();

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
          tempList.isEmpty && widget.controller.text.isNotEmpty ? false : true;
    });
    // mark that the overlay widget needs to be rebuilt so results can show
    _overlayEntry.markNeedsBuild();
  }

  void updateGetItems() {
    // mark that the overlay widget needs to be rebuilt
    // so loader can show
    _overlayEntry.markNeedsBuild();
    if (widget.controller.text.length > widget.minStringLength) {
      setLoading();
    } else {
      // reset the list if we ever have less than 2 characters
      resetList();
    }
  }

  void updateList() {
    setLoading();
    // set the filtered list using the initial list
    filteredList = widget.initialList;

    // create an empty temp list
    List tempList = <dynamic>[];
    // loop through each item in filtered items
    for (int i = 0; i < filteredList!.length; i++) {
      // lowercase the item and see if the item contains the string of text from the lowercase search
      if (filteredList![i]
          .toLowerCase()
          .contains(widget.controller.text.toLowerCase())) {
        // if there is a match, add to the temp list
        tempList.add(filteredList![i]);
      }
    }
    // helper function to set tempList and other state props
    resetState(tempList);
  }

  @override
  void initState() {
    super.initState();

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
          widget.controller.clear();
        }
        // if we have a list of items, make sure the text input matches one of them
        // if not, clear the input
        if (filteredList!.isNotEmpty) {
          bool textMatchesItem = false;
          if (widget.getSelectedValue != null) {
            // try to match the label against what is set on controller
            textMatchesItem = filteredList!
                .any((item) => item.label == widget.controller.text);
          } else {
            textMatchesItem = filteredList!.contains(widget.controller.text);
          }
          if (textMatchesItem == false) widget.controller.clear();
          resetList();
        }
      }
    });
  }

  ListView _listViewBuilder(context) {
    if (itemsFound == false) {
      return ListView(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        controller: _scrollController,
        children: <Widget>[
          GestureDetector(
            onTap: () {
              // clear the text field controller to reset it
              widget.controller.clear();
              setState(() {
                itemsFound = false;
              });
              // reset the list so it's empty and not visible
              resetList();
              // remove the focus node so we aren't editing the text
              FocusScope.of(context).unfocus();
            },
            child: ListTile(
              title: Text("No matching items."),
              trailing: Icon(Icons.cancel),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      controller: _scrollController,
      itemCount: filteredList!.length,
      itemBuilder: (context, i) {
        return GestureDetector(
            key: ValueKey('search_list_detector_${i}'),
            onTap: () {
              // set the controller value to what was selected
              setState(() {
                // if we have a label property, and getSelectedValue function
                // send getSelectedValue to parent widget using the label property
                if (widget.getSelectedValue != null) {
                  widget.controller.text = filteredList![i].label;
                  widget.getSelectedValue!(filteredList![i]);
                } else {
                  widget.controller.text = filteredList![i];
                }
                widget.onSelect?.call(i);
              });
              // reset the list so it's empty and not visible
              resetList();
              // remove the focus node so we aren't editing the text
              FocusScope.of(context).unfocus();
            },
            child: ListTile(
                title: widget.getSelectedValue != null
                    ? Text(filteredList![i].label)
                    : Text(filteredList![i])));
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
    if (itemsFound == true && filteredList!.isNotEmpty ||
        itemsFound == false && widget.controller.text.isNotEmpty) {
      return Container(
          height: calculateHeight().toDouble(),
          child: decoratedScrollbar(_listViewBuilder(context)));
    }
    return null;
  }

  num heightByLength(int length) {
    return itemHeight * length;
  }

  num calculateHeight() {
    if (filteredList!.length > 1) {
      if (widget.itemsInView <= filteredList!.length) {
        return heightByLength(widget.itemsInView);
      }

      return heightByLength(filteredList!.length);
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
    return CompositedTransformTarget(
      link: _layerLink,
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: context.getColor(AppColor.primary_dark_grey),
            ),
        decoration: InputDecoration(
          fillColor: context.getColor(AppColor.primary_light_grey2),
          label: Container(
            color: context.getColor(AppColor.primary_white),
            child: Padding(
              padding: EdgeInsets.only(
                  left: Constants.kPadding4, right: Constants.kPadding4),
              child: Text.rich(
                TextSpan(
                  children: <InlineSpan>[
                    WidgetSpan(child: Text(widget.label)),
                    WidgetSpan(
                      child: Text(
                        "*",
                        style: TextStyle(
                          color: context.getColor(AppColor.primary_red),
                        ),
                      ),
                    )
                  ],
                ),
              )
              /*widget.isMandatory
                  ? Text.rich(
                TextSpan(
                  children: <InlineSpan>[
                    WidgetSpan(
                        child:
                        Text(widget.label)),
                    WidgetSpan(
                      child: Text(
                        "*",
                        style: TextStyle(
                          color: context.getColor(
                              AppColor.primary_red),
                        ),
                      ),
                    )
                  ],
                ),
              )
                  : Text.rich(WidgetSpan(
                  child: Text(widget.label)))*/
              ,
            ),
          ),
          hintText: widget.hintText,
          labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: context.getColor(AppColor.primary_dark_grey),
              ),
          hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: context.getColor(AppColor.primary_dark_grey),
              ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
            borderSide: BorderSide(
              color: /*widget.isError
                  ? context
                  .getColor(AppColor.dark_error_red)
                  :*/
                  context.getColor(AppColor.secondary_blue),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
            borderSide: BorderSide(
              color: /*widget.isError
                  ? context
                  .getColor(AppColor.dark_error_red)
                  :*/
                  context.getColor(AppColor.secondary_blue),
            ),
          ),
          suffixIcon: IconButton(
            key: ValueKey("textfield_search_clear"),
            onPressed: () {
              resetList();
              widget.onClear?.call();
            },
            icon: Icon(
              widget.controller.text.isEmpty
                  ? FOSIcons.search_black
                  : FOSIcons.close,
              size: Constants.kSize24,
              color: context.getColor(AppColor.primary_dark_grey),
            ),
          ),
        ),
        onChanged: (String value) {
          // every time we make a change to the input, update the list
          widget.onChange?.call(value);
          _debouncer.run1(() {
            setState(() {
              updateList();
            });
          });
        },
      ),
    );
  }
}

class Debouncer {
  /// A length of time in milliseconds used to delay a function call
  final int? milliseconds;

  /// A callback function to execute
  VoidCallback? action;

  /// A count-down timer that can be configured to fire once or repeatedly.
  Timer? _timer;

  /// Creates a Debouncer that executes a function after a certain length of time in milliseconds
  Debouncer({this.milliseconds});

  void run1(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds!), action);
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
