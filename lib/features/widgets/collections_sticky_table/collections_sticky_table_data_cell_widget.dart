import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:flutter/material.dart";

import "../../../core/extensions/collection_localization_extension.dart";
import "../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../core/utils/fos_number_formatter.dart";
import "../../common/master_config.dart";
import "collection_metric_entity.dart";

class CollectionsStickyTableDataCellWidget extends StatelessWidget {
  final HeaderRow column;
  final StickyRow<CollectionsMetricEntity?> row;
  final bool isFooter;
  final bool isLastRow;

  const CollectionsStickyTableDataCellWidget({
    super.key,
    required this.column,
    required this.row,
    required this.isFooter,
    required this.isLastRow,
  });

  @override
  Widget build(BuildContext context) {
    switch (row.value?.format) {
      case DashboardItemFormat.checkBox:
        return (!isFooter && (row.value?.value as num) > 0.0)
            ? Icon(
                FOSIcons.verified_icon,
                color: context.getColor(AppColor.secondary_green),
                size: Constants.kSize18,
              )
            : DataTableCellWidget(
                value: isFooter
                    ? "${_formatFooterLabel(context, column, row)}"
                    : "${_formatDataLabel(context, row.value)}",
                bgColor: Colors.white,
                titleColor: _dataCellTitleColor(row.value),
                border: Border(
                  left: BorderSide(
                    color: Colors.black12,
                    width: 0.5,
                  ),
                  right: BorderSide(
                    color: Colors.black12,
                    width: 0.5,
                  ),
                  bottom: isLastRow
                      ? BorderSide(
                          color: Colors.black12,
                          width: 0.5,
                        )
                      : BorderSide.none,
                ),
                fontWeight: FontWeight.w600,
              );
      case DashboardItemFormat.percentage:
      case DashboardItemFormat.amount:
      case DashboardItemFormat.yesOrNo:
      case DashboardItemFormat.invalid:
      case DashboardItemFormat.outOf:
      case DashboardItemFormat.distance:
      case DashboardItemFormat.string:
      case DashboardItemFormat.none:
      case null:
        return DataTableCellWidget(
          value: isFooter
              ? "${_formatFooterLabel(context, column, row)}"
              : "${_formatDataLabel(context, row.value)}",
          bgColor: Colors.white,
          titleColor: _dataCellTitleColor(row.value),
          border: Border(
            left: BorderSide(
              color: Colors.black12,
              width: 0.5,
            ),
            right: BorderSide(
              color: Colors.black12,
              width: 0.5,
            ),
            bottom: isLastRow
                ? BorderSide(
                    color: Colors.black12,
                    width: 0.5,
                  )
                : BorderSide.none,
          ),
          fontWeight: FontWeight.w600,
        );

      // TODO: Handle this case.
    }
  }

  Color _dataCellTitleColor(CollectionsMetricEntity? metricsEntity) {
    switch (metricsEntity?.format) {
      case DashboardItemFormat.yesOrNo:
        if (metricsEntity?.value != null) {
          return metricsEntity!.value == 0 ? Colors.black : Colors.red;
        } else {
          return Colors.black;
        }
      default:
        return Colors.black;
    }
  }

  String _formatFooterLabel(BuildContext context, HeaderRow column,
      StickyRow<CollectionsMetricEntity?> row) {
    if (row.value == null || row.value == -1) {
      return context.collectionCommonLocalization.collectionTableNoData;
    }
    final metricEntity = row.value!;
    switch (row.value!.format) {
      case DashboardItemFormat.invalid:
        return context.collectionCommonLocalization.collectionTableNoData;
      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(metricEntity.value, symbol: "${metricEntity.format.applyTo()}")}";
      case DashboardItemFormat.percentage:
        return "${metricEntity.value.toStringAsFixed(2)}";
      case DashboardItemFormat.distance:
        return "${metricEntity.value.toStringAsFixed(2)} Kms";
      case DashboardItemFormat.outOf:
        return metricEntity.format
            .applyTo(value: metricEntity.value.toString());
      case DashboardItemFormat.checkBox:
        return "${metricEntity.value.toStringAsFixed(0)}";
      case DashboardItemFormat.yesOrNo:
      case DashboardItemFormat.string:
      case DashboardItemFormat.none:
        return metricEntity.format
            .applyTo(value: metricEntity.value.toStringAsFixed(0));

      // TODO: Handle this case.
    }
  }

  String _formatDataLabel(
      BuildContext context, CollectionsMetricEntity? metricEntity) {
    if (metricEntity == null || metricEntity.value == -1) {
      return context.collectionCommonLocalization.collectionTableNoData;
    }
    switch (metricEntity.format) {
      case DashboardItemFormat.invalid:
        return context.collectionCommonLocalization.collectionTableNoData;

      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(metricEntity.value, symbol: "${metricEntity.format.applyTo()}")}";

      case DashboardItemFormat.percentage:
        return "${metricEntity.value.toStringAsFixed(2)}";

      case DashboardItemFormat.yesOrNo:
        return "${metricEntity.value == 0 ? context.collectionCommonLocalization.collectionTableNo : context.collectionCommonLocalization.collectionTableYes}";

      case DashboardItemFormat.checkBox:
        return "-";

      case DashboardItemFormat.distance:
        return "${metricEntity.value.toStringAsFixed(2)} Kms";

      case DashboardItemFormat.outOf:
        return metricEntity.format.applyTo(value: metricEntity.value);

      case DashboardItemFormat.string:
        return metricEntity.value;
      case DashboardItemFormat.none:
        return metricEntity.format
            .applyTo(value: metricEntity.value.toStringAsFixed(0));
    }
  }
}
