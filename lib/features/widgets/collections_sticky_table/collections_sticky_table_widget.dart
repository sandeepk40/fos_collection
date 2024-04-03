import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:dls/widgets/sticky_table/sticky_table_widget.dart";
import "package:flutter/material.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../core/utils/fos_number_formatter.dart";
import "../../common/master_config.dart";
import "collection_metric_entity.dart";
import "fraction.dart";

class CollectionsStickyTableWidget extends StatelessWidget {
  final List<HeaderRow> headers;
  final Map<StickyColumn, List<StickyRow<CollectionsMetricEntity>>> bodyData;
  final int totalContract;

  CollectionsStickyTableWidget({
    super.key,
    required this.bodyData,
    required this.headers,
    required this.totalContract,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Constants.kPadding16,
          Constants.kPadding24, Constants.kPadding0, Constants.kPadding0),
      child: StickyTableWidget<CollectionsMetricEntity>(
        emptyCellFill: (order) {
          return StickyRow<CollectionsMetricEntity>(
            order: order,
            value: CollectionsMetricEntity(
                title: "-",
                value: 0,
                type: "",
                format: DashboardItemFormat.invalid),
          );
        },
        cellBodyHeight: Constants.kSize68,
        cellWidth: Constants.kSize120,
        footerLeftCornerItem: () {
          return StickyColumn(
              title:
                  "${context.collectionCommonLocalization.collectionTableTotal} ($totalContract)");
        },
        footerCalculation: (column, columnDataItems) =>
            _calculateFooterValues(column, columnDataItems),
        firstHeaderCellBuilder: () {
          return Container(
            decoration: BoxDecoration(
              color: context.getColor(AppColor.secondary_light_blue2),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
              border: Border.all(
                color: Colors.white10,
              ),
            ),
            child: Center(
              child: Text(
                context.collectionCommonLocalization.collectionTableFieldsName,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
              ),
            ),
          );
        },
        headerRowList: headers,
        headerRowBuilder: (int index, HeaderRow element, bool isCornerItem) {
          return Container(
            decoration: BoxDecoration(
              color: context.getColor(AppColor.secondary_light_blue2),
              borderRadius: BorderRadius.only(
                  topRight:
                      Radius.circular(isCornerItem ? Constants.kSize10 : 0)),
            ),
            child: DataTableCellWidget(
              value: _formatHeaderLabel(element),
              fontWeight: FontWeight.w500,
            ),
          );
        },
        stickyColumnItemBuilder: (StickyColumn column,
            List<StickyRow<CollectionsMetricEntity?>> rows, bool isCornerItem) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft:
                      Radius.circular(isCornerItem ? Constants.kSize10 : 0)),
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
        },
        dataItemBuilder: (HeaderRow column,
            StickyRow<CollectionsMetricEntity?> row,
            bool isLastRow,
            bool isFooter) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomRight:
                      Radius.circular(isLastRow ? Constants.kSize10 : 0)),
            ),
            child: _loadDataCellWidget(context,
                column: column,
                row: row,
                isFooter: isFooter,
                isLastRow: isLastRow),
          );
        },
        bodyData: bodyData,
      ),
    );
  }

  CollectionsMetricEntity _calculateFooterValues(HeaderRow column,
      List<StickyRow<CollectionsMetricEntity?>> columnDataItems) {
    var totalCount;
    totalCount = columnDataItems.fold(0.0, (previousValue, element) {
      double count = 0.0;
      if (element.value == null) {
        return previousValue + count;
      }
      switch (column.formatType) {
        case HeaderFormatType.none:
          count = 0;
          break;

        case HeaderFormatType.numeric:
        case HeaderFormatType.amount:
        case HeaderFormatType.distance:
        case HeaderFormatType.checkBox:
        case HeaderFormatType.yesOrNo:
        case HeaderFormatType.percent:
          count = (element.value?.value as num).toDouble();
          break;

        case HeaderFormatType.outOf:
          count = 0.0;
      }
      return previousValue + count;
    });

    switch (column.formatType) {
      case HeaderFormatType.percent:
        totalCount /= columnDataItems.length;
        break;

      case HeaderFormatType.outOf:
        totalCount = columnDataItems
            .map((element) {
              return _parseFraction(element.value?.value);
            })
            .reduce((acc, fraction) => acc + fraction)
            .toString();
        break;
      default:
        break;
    }

    return CollectionsMetricEntity(
        value: totalCount,
        format: _mapColumnTypeToPerformanceType(column),
        type: column.order.toString(),
        title: "$totalCount");
  }

  Fraction _parseFraction(String fractionString) {
    List<String> parts = fractionString.split("/");
    int numerator = int.parse(parts[0]);
    int denominator = int.parse(parts[1]);
    return Fraction(numerator, denominator);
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
      case HeaderFormatType.outOf:
        return headerRow.title;
    }
  }

  DashboardItemFormat _mapColumnTypeToPerformanceType(HeaderRow headerRow) {
    switch (headerRow.formatType) {
      case HeaderFormatType.amount:
        return DashboardItemFormat.amount;
      case HeaderFormatType.percent:
        return DashboardItemFormat.percentage;
      case HeaderFormatType.yesOrNo:
        return DashboardItemFormat.none;
      case HeaderFormatType.outOf:
        return DashboardItemFormat.outOf;
      case HeaderFormatType.distance:
        return DashboardItemFormat.distance;
      case HeaderFormatType.checkBox:
        return DashboardItemFormat.checkBox;
      case HeaderFormatType.none:
      case HeaderFormatType.numeric:
        return DashboardItemFormat.none;
    }
  }

  Widget _loadDataCellWidget(BuildContext context,
      {required HeaderRow column,
      required StickyRow<CollectionsMetricEntity?> row,
      required bool isFooter,
      required bool isLastRow}) {
    switch (row.value?.format) {
      case DashboardItemFormat.checkBox:
        return (!isFooter && (row.value?.value as num) > 0.0)
            ? Icon(
                FOSIcons.check_circle,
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
    }
  }

  String _formatDataLabel(
      BuildContext context, CollectionsMetricEntity? metricEntity) {
    if (metricEntity == null) {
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
      case DashboardItemFormat.none:
        return metricEntity.format
            .applyTo(value: metricEntity.value.toStringAsFixed(2));
    }
  }

  String _formatFooterLabel(BuildContext context, HeaderRow column,
      StickyRow<CollectionsMetricEntity?> row) {
    if (row.value == null) {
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
      case DashboardItemFormat.none:
        return metricEntity.format
            .applyTo(value: metricEntity.value.toStringAsFixed(2));
    }
  }
}
