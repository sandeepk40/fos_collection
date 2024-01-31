import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary_entity.dart";

class CollectionToggleButtonWidget extends StatefulWidget {
  final CollectionSummaryType selected;
  final List<CollectionSummaryType> items;
  final Function(CollectionSummaryType selected) onDataReady;

  final Function(CollectionSummaryType type)? onToggleSelectionCallback;

  CollectionToggleButtonWidget({
    super.key,
    required this.items,
    CollectionSummaryType? initial,
    this.onToggleSelectionCallback,
    required this.onDataReady,
  }) : selected = initial ?? CollectionSummaryType.ftd;

  @override
  State<CollectionToggleButtonWidget> createState() =>
      _CollectionToggleButtonWidgetState();
}

class _CollectionToggleButtonWidgetState
    extends State<CollectionToggleButtonWidget> {
  late CollectionSummaryType selected;

  @override
  void initState() {
    super.initState();
    selected = widget.selected;
    widget.onDataReady(selected);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ToggleButtons(
        constraints: BoxConstraints(
            maxHeight: Constants.kSize28,
            minHeight: Constants.kSize28,
            maxWidth: Constants.kSize48,
            minWidth: Constants.kSize48),
        borderColor: context.getColor(AppColor.primary_grey),
        fillColor: context.getColor(AppColor.secondary_blue),
        color: context.getColor(AppColor.primary_grey),
        borderWidth: 0,
        selectedBorderColor: context.getColor(AppColor.secondary_blue),
        selectedColor: context.getColor(AppColor.primary_white),
        borderRadius: BorderRadius.circular(Constants.kSize6),
        onPressed: (int index) {
          setState(() {
            switch (index) {
              case 0:
                selected = CollectionSummaryType.ftd;
                widget.onToggleSelectionCallback!(CollectionSummaryType.ftd);
                break;
              case 1:
                selected = CollectionSummaryType.mtd;
                widget.onToggleSelectionCallback!(CollectionSummaryType.mtd);
                break;
              default:
                selected = CollectionSummaryType.ftd;
                widget.onToggleSelectionCallback!(CollectionSummaryType.ftd);
                break;
            }
          });
        },
        isSelected: getSelectedToggle(widget.items, selected),
        children: getItems(context, widget.items),
      ),
    );
  }

  List<bool> getSelectedToggle(
      List<CollectionSummaryType> items, CollectionSummaryType selected) {
    return items.map((e) {
      return selected == e;
    }).toList();
  }

  List<Widget> getItems(
      BuildContext context, List<CollectionSummaryType> items) {
    return items.map((e) {
      return Text(mapToTitle(context, e),
          style: AppFonts.georamaSemiBold10
            ..copyWith(fontWeight: FontWeight.w400));
    }).toList();
  }

  String mapToTitle(BuildContext context, CollectionSummaryType type) {
    switch (type) {
      case CollectionSummaryType.ftd:
        return context.collectionCommonLocalization.ftdText;
      case CollectionSummaryType.mtd:
        return context.collectionCommonLocalization.mtdText;
      case CollectionSummaryType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
