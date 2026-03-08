import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:dls/widgets/sticky_table/sticky_table_widget.dart";
import "package:flutter/material.dart";
// import "package:test/test.dart";

import "../../../core/extensions/collection_localization_extension.dart";
import "../../activities_list/presentation/activities_list_constants.dart";
import "../../common/master_config.dart";
import "collection_metric_entity.dart";
import "collections_sticky_table_data_cell_widget.dart";
import "collections_sticky_table_header_widget.dart";
import "collections_sticky_table_sticky_column_widget.dart";
import "fraction.dart";
import "format_type_extensions.dart";

typedef customFooterCalculus<T> = T? Function(
    HeaderRow column, List<StickyRow<T?>> columnDataItems);

class CollectionsStickyTableWidget extends StatelessWidget {
  final List<HeaderRow> headers;
  final Map<StickyColumn, List<StickyRow<CollectionsMetricEntity>>> bodyData;
  final int totalContract;
  final customFooterCalculus<CollectionsMetricEntity>? footerCalculation;
  final bool showTotalFooter;
  final bool isActivity;

  CollectionsStickyTableWidget({
    super.key,
    required this.bodyData,
    required this.headers,
    required this.totalContract,
    this.footerCalculation,
    this.showTotalFooter = true,
    this.isActivity = false,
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
                title:
                    context.collectionCommonLocalization.collectionTableNoData,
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
            footerCalculation != null &&
                    footerCalculation!.call(column, columnDataItems) != null
                ? footerCalculation!.call(column, columnDataItems)!
                : _calculateFooterValues(column, columnDataItems),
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
                isActivity
                    ? ActivitiesListConstants.kContractNumber
                    : context
                        .collectionCommonLocalization.collectionTableFieldsName,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
              ),
            ),
          );
        },
        headerRowList: headers,
        headerRowBuilder: (int index, HeaderRow element, bool isCornerItem) {
          return CollectionsStickyTableHeaderWidget(
            element: element,
            isCornerItem: isCornerItem,
          );
        },
        stickyColumnItemBuilder: (StickyColumn column,
            List<StickyRow<CollectionsMetricEntity?>> rows, bool isCornerItem) {
          return CollectionsStickyTableStickyColumnWidget(
            column: column,
            rows: rows,
            isCornerItem: isCornerItem,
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
            child: CollectionsStickyTableDataCellWidget(
                column: column,
                row: row,
                isFooter: isFooter,
                isLastRow: isLastRow),
          );
        },
        bodyData: bodyData,
        showTotalFooter: showTotalFooter,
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
        case HeaderFormatType.string:
        case HeaderFormatType.percent:
          num numberValue = element.value?.value as num;
          count = numberValue.clamp(0, double.infinity).toDouble();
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
              String value = "0/0";
              switch (element.value?.value.runtimeType) {
                case String:
                  value = element.value?.value;
              }
              return _parseFraction(value);
            })
            .fold(Fraction(0, 0), (acc, fraction) => acc + fraction)
            .toString();
        break;
      default:
        break;
    }

    return CollectionsMetricEntity(
        value: totalCount,
        format: column.formatType.mapToTableDashboardItemFormat(),
        type: column.order.toString(),
        title: "$totalCount");
  }

  Fraction _parseFraction(String fractionString) {
    List<String> parts = fractionString.split("/");
    int numerator = int.parse(parts[0]);
    int denominator = int.parse(parts[1]);
    return Fraction(numerator, denominator);
  }
}
