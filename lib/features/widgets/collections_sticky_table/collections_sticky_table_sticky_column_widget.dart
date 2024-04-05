import "package:dls/assets/constants.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:flutter/material.dart";

import "collection_metric_entity.dart";

class CollectionsStickyTableStickyColumnWidget extends StatelessWidget {
  final StickyColumn column;
  final List<StickyRow<CollectionsMetricEntity?>> rows;
  final bool isCornerItem;

  const CollectionsStickyTableStickyColumnWidget(
      {super.key,
      required this.column,
      required this.rows,
      required this.isCornerItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(isCornerItem ? Constants.kSize10 : 0)),
      ),
      child: DataTableCellWidget(
        border: Border(
          left: BorderSide(
            color: Colors.black12,
            width: 0.5,
          ),
          bottom: isCornerItem
              ? BorderSide(
                  color: Colors.black12,
                  width: 0.5,
                )
              : BorderSide.none,
        ),
        fontWeight: isCornerItem ? FontWeight.w600 : FontWeight.w400,
        value: "${column.title}",
      ),
    );
  }
}
