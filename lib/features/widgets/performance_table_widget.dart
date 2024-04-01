import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:dls/widgets/sticky_table/sticky_table_widget.dart";
import "package:flutter/material.dart";

import "../../core/extensions/collection_localization_extension.dart";
import "../../core/extensions/dashboard_item_format_extension.dart";
import "../../core/utils/fos_number_formatter.dart";
import "../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../common/master_config.dart";
import "../my_calendar/domain/entities/reportee_entity.dart";

class PerformanceTableWidget extends StatefulWidget {
  final Map<ReporteeEntity, List<PerformanceMetricEntity>> bodyData;
  final List<DashboardDataValueEntity> headerRows;
  final int totalContract;

  const PerformanceTableWidget({
    super.key,
    required this.bodyData,
    required this.headerRows,
    required this.totalContract,
  });

  @override
  State<PerformanceTableWidget> createState() => _PerformanceTableWidgetState();
}

class _PerformanceTableWidgetState extends State<PerformanceTableWidget> {
  late List<HeaderRow> headers = [];
  late Map<StickyColumn, List<StickyRow<PerformanceMetricEntity>>> bodyData =
      {};

  @override
  void initState() {
    headers = widget.headerRows.map((e) {
      return HeaderRow(
          order: widget.headerRows.indexOf(e),
          title: e.value ?? "*",
          formatType: _mapFormatTypes(e.format));
    }).toList();

    bodyData = widget.bodyData.map((key, value) {
      return MapEntry(
          StickyColumn(
              title: "${key.name}\n(${key.contractCount?.toInt()})" ?? "-"),
          value.map((element) {
            return StickyRow(order: element.order, value: element);
          }).toList());
    });
    super.initState();
  }

  HeaderFormatType _mapFormatTypes(DashboardItemFormat format) {
    switch (format) {
      case DashboardItemFormat.percentage:
        return HeaderFormatType.percent;
      case DashboardItemFormat.amount:
        return HeaderFormatType.amount;
      case DashboardItemFormat.none:
        return HeaderFormatType.numeric;
      case DashboardItemFormat.invalid:
        return HeaderFormatType.numeric;
      case DashboardItemFormat.yesOrNo:
        return HeaderFormatType.none;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Constants.kPadding16, Constants.kPadding24, Constants.kPadding0,  Constants.kPadding0),
      child: StickyTableWidget<PerformanceMetricEntity>(
        emptyCellFill: (order) {
          return StickyRow<PerformanceMetricEntity>(
            order: order,
            value: PerformanceMetricEntity(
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
                  "${context.collectionCommonLocalization.total} (${widget.totalContract})");
        },
        footerCalculation: (HeaderRow column,
            List<StickyRow<PerformanceMetricEntity?>> columnDataItems) {
          var totalCount = columnDataItems.fold(0.0, (previousValue, element) {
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
                count = element.value?.value ?? 0;
                break;

              // Needs fix for average value & not just total.
              case HeaderFormatType.percent:
                count = element.value?.value as double;
                break;

              case HeaderFormatType.checkBox:
              case HeaderFormatType.yesOrNo:
                count = element.value?.value as double;
                break;
            }
            return previousValue + count;
          });
          if (column.formatType == HeaderFormatType.percent) {
            totalCount = totalCount / columnDataItems.length;
          }
          return PerformanceMetricEntity(
              value: totalCount,
              format: _mapColumnTypeToPerformanceType(column),
              type: column.order.toString(),
              title: "$totalCount");
        },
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
                context.collectionCommonLocalization.performanceTableFieldName,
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
                  topRight: Radius.circular(isCornerItem ? Constants.kSize10 : 0)),
            ),
            child: DataTableCellWidget(
              value: _formatHeaderLabel(element),
              fontWeight: FontWeight.w500,
            ),
          );
        },
        stickyColumnItemBuilder: (StickyColumn column,
            List<StickyRow<PerformanceMetricEntity?>> rows, bool isCornerItem) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(isCornerItem ?  Constants.kSize10  : 0)),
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
            StickyRow<PerformanceMetricEntity?> row,
            bool isLastRow,
            bool isFooter) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(isLastRow ?  Constants.kSize10  : 0)),
            ),
            child: DataTableCellWidget(
              value: isFooter
                  ? "${_formatFooterLabel(column, row)}"
                  : "${_formatDataLabel(column, row)}",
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
            ),
          );
        },
        bodyData: bodyData,
      ),
    );
  }

  Color _dataCellTitleColor(PerformanceMetricEntity? performanceMetricEntity) {
    switch (performanceMetricEntity?.format) {
      case DashboardItemFormat.yesOrNo:
        if (performanceMetricEntity?.value != null) {
          return performanceMetricEntity!.value == 0
              ? Colors.black
              : Colors.red;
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
      default:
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
      default:
        return DashboardItemFormat.none;
    }
  }

  String _formatDataLabel(
      HeaderRow column, StickyRow<PerformanceMetricEntity?> row) {
    return _formatValue(row.value);
  }

  String _formatValue(PerformanceMetricEntity? performanceMetricEntity) {
    if (performanceMetricEntity == null) {
      return context.collectionCommonLocalization.performanceTableNoData;
    }
    switch (performanceMetricEntity.format) {
      case DashboardItemFormat.invalid:
        return context.collectionCommonLocalization.performanceTableNoData;

      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(performanceMetricEntity.value, symbol: "${performanceMetricEntity.format.applyTo()}")}";

      case DashboardItemFormat.percentage:
        return "${performanceMetricEntity.value.toStringAsFixed(2)}";

      case DashboardItemFormat.yesOrNo:
        return "${performanceMetricEntity.value == 0 ? context.collectionCommonLocalization.performanceTableNo : context.collectionCommonLocalization.performanceTableYes}";

      default:
        return performanceMetricEntity.format
            .applyTo(value: performanceMetricEntity.value.toStringAsFixed(2));
    }
  }

  String _formatFooterLabel(
      HeaderRow column, StickyRow<PerformanceMetricEntity?> row) {
    if (row.value == null) {
      return  context.collectionCommonLocalization.performanceTableNoData;
    }
    final performanceMetricEntity = row.value!;
    switch (row.value?.format) {
      case DashboardItemFormat.invalid:
        return  context.collectionCommonLocalization.performanceTableNoData;
      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(performanceMetricEntity.value, symbol: "${performanceMetricEntity.format.applyTo()}")}";
      case DashboardItemFormat.percentage:
        return "${performanceMetricEntity.value.toStringAsFixed(2)}";
      default:
        return performanceMetricEntity.format
            .applyTo(value: performanceMetricEntity.value.toStringAsFixed(2));
    }
  }
}
