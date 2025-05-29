import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:flutter/widgets.dart";

class CollectionsStickyTableHeaderWidget extends StatelessWidget {
  final HeaderRow element;
  final bool isCornerItem;

  const CollectionsStickyTableHeaderWidget(
      {super.key, required this.element, required this.isCornerItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.getColor(AppColor.secondary_light_blue2),
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(isCornerItem ? Constants.kSize10 : 0)),
      ),
      child: DataTableCellWidget(
        value: _formatHeaderLabel(element),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  String _formatHeaderLabel(HeaderRow headerRow) {
    switch (headerRow.formatType) {
      case HeaderFormatType.amount:
        return headerRow.title;
      case HeaderFormatType.percent:
        return "${headerRow.title} (%)";
      case HeaderFormatType.numeric:
      case HeaderFormatType.checkBox:
      case HeaderFormatType.yesOrNo:
      case HeaderFormatType.none:
      case HeaderFormatType.distance:
      case HeaderFormatType.string:
      case HeaderFormatType.outOf:
        return headerRow.title;
    }
  }
}
