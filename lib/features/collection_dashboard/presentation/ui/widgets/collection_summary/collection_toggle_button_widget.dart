import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary/collection_summary_type.dart";

class CollectionToggleButtonWidget extends StatelessWidget {
  final CollectionSummaryType selected;
  final List<CollectionSummaryType> items;
  final AppColor switchColor;

  final Function(CollectionSummaryType type)? onToggleSelectionCallback;

  CollectionToggleButtonWidget(
      {super.key,
      required this.items,
      CollectionSummaryType? initial,
      AppColor? switchColor,
      this.onToggleSelectionCallback})
      : selected = initial ?? CollectionSummaryType.undefined,
        switchColor = switchColor ?? AppColor.primary_grey;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ToggleButtons(
        constraints: BoxConstraints(
            maxHeight: Constants.kSize28,
            minHeight: Constants.kSize28,
            maxWidth: Constants.kSize48,
            minWidth: Constants.kSize48),
        borderColor: context.getColor(switchColor),
        fillColor: context.getColor(AppColor.secondary_blue),
        color: context.getColor(switchColor),
        borderWidth: 0,
        selectedBorderColor: context.getColor(AppColor.secondary_blue),
        selectedColor: context.getColor(AppColor.primary_white),
        borderRadius: BorderRadius.circular(Constants.kSize6),
        onPressed: (int index) {
          switch (index) {
            case 0:
              onToggleSelectionCallback!(CollectionSummaryType.ftd);
              break;
            case 1:
              onToggleSelectionCallback!(CollectionSummaryType.mtd);
              break;
            default:
              onToggleSelectionCallback!(CollectionSummaryType.undefined);
              break;
          }
        },
        isSelected: getSelectedToggle(items, selected),
        children: getItems(context, items),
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
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ));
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
