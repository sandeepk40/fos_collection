import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary_entity.dart";

class CollectionToggleButtonWidget extends StatefulWidget {
  final Function(CollectionSummaryType type)? onToggleSelectionCallback;
  List<bool> selectedToggle;
  CollectionToggleButtonWidget({
    super.key,
    this.onToggleSelectionCallback,
    this.selectedToggle = const [true, false],
  });

  @override
  State<CollectionToggleButtonWidget> createState() =>
      _CollectionToggleButtonWidgetState();
}

class _CollectionToggleButtonWidgetState
    extends State<CollectionToggleButtonWidget> {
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
            if (index == 0) {
              widget.selectedToggle = [true, false];
            } else {
              widget.selectedToggle = [false, true];
            }
            widget.onToggleSelectionCallback!(index == 0
                ? CollectionSummaryType.ftd
                : CollectionSummaryType.mtd);
          });
        },
        isSelected: widget.selectedToggle,
        children: <Widget>[
          Text(context.collectionCommonLocalization.ftdText,
              style: AppFonts.georamaSemiBold10
                ..copyWith(fontWeight: FontWeight.w400)),
          Text(
            context.collectionCommonLocalization.mtdText,
            style: AppFonts.georamaSemiBold10
              ..copyWith(fontWeight: FontWeight.w400),
          )
        ],
      ),
    );
  }
}
