import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:dls/widgets/sticky_table/sticky_table_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/performance_details_bloc.dart";
import "../bloc/performance_details_event.dart";
import "../bloc/performance_details_state.dart";

class PerformanceDetailsScreen extends StatelessWidget {
  PerformanceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PerformanceDetailsScreenBloc()..add(PerformanceDetailsInitialEvent()),
      child: PerformanceDetailsScreenView(),
    );
  }
}

class PerformanceDetailsScreenView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PerformanceDetailsScreenBloc, PerformanceDetailsState>(
      listener: (context, state) {
        switch (state.status) {
          case PerformanceDetailsStatus.failure:
            CommonUtils.showSnackBar(state.errorMessage, context);
            break;
          default:
            break;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.collectionCommonLocalization.rollRateTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            trailingIcons: <Widget>[
              kebabMenuButton(
                  key: GlobalKey(),
                  popList: [
                    context.collectionCommonLocalization.raiseATicketText,
                  ],
                  onItemSelected: (onItemSelected) {
                    switch (onItemSelected) {
                      case 0:
                        {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (context) {
                            return RaiseATicketScreen();
                          }));
                        }
                    }
                  })
            ],
            leadingIcon: IconButton(
              icon: Icon(
                FOSIcons.back_icon,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_grey),
                semanticLabel:
                    context.collectionCommonLocalization.backButtonLabelText,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: state.status == PerformanceDetailsStatus.loading
              ? Center(child: CustomLoadingIndicator())
              : Container(
                child: Center(
                    child: Flexible(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 24, 0, 0),
                        child: StickyTableWidget(
                          cellBodyHeight: 56,
                          cellWidth: 110,
                          firstHeaderCellBuilder: () {
                            return Container(
                              decoration: BoxDecoration(
                                color: context.getColor(AppColor.secondary_light_blue2),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10)),
                                border: Border.all(
                                  color: Colors.white10,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Executive\n (Total no. of contract)",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            );
                          },
                          headerRowList:  state.headerRows?.map((headerRowData) {
                            // Extracting data from headerRowData
                            int order = headerRowData.order;
                            String title = headerRowData.title;
                            HeaderFormatType? formatType = headerRowData.formatType;

                            // Creating a HeaderRow object
                            return HeaderRow(
                              order: order,
                              title: title,
                              formatType: formatType,
                            );
                          }).toList() ?? [],
                            //[
                          //   HeaderRow(
                          //       order: 0,
                          //       title: "Total collections",
                          //       formatType: HeaderFormatType.numeric),
                          //   HeaderRow(
                          //     order: 2,
                          //     title: "Digital payments",
                          //   ),
                          //   HeaderRow(
                          //       order: 4,
                          //       title: "Employee logged In",
                          //       formatType: HeaderFormatType.yesOrNo),
                          //   HeaderRow(
                          //       order: 5,
                          //       title: "Collection Effeciency",
                          //       formatType: HeaderFormatType.percent),
                          // ],




                          headerRowBuilder:
                              (int index, HeaderRow element, bool isCornerItem) {
                            return Container(
                              decoration: BoxDecoration(
                                color: context.getColor(AppColor.secondary_light_blue2),
                                borderRadius: BorderRadius.only(
                                    topRight:
                                        Radius.circular(isCornerItem ? 10 : 0)),
                              ),
                              child: DataTableCellWidget(
                                value: _formatHeaderLabel(element),
                                fontWeight: FontWeight.w500,
                              ),
                            );
                          },
                          stickyColumnItemBuilder: (StickyColumn column,
                              List<StickyRow> rows, bool isCornerItem) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    bottomLeft:
                                        Radius.circular(isCornerItem ? 10 : 0)),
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
                                fontWeight: isCornerItem
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                value: "${column.title}\n(${rows.length})",
                              ),
                            );
                          },
                          dataItemBuilder: (HeaderRow column, StickyRow row,
                              bool isLastRow, bool isFooter) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    bottomRight:
                                        Radius.circular(isLastRow ? 10 : 0)),
                              ),
                              child: DataTableCellWidget(
                                value: isFooter
                                    ? "${_formatFooterLabel(column, row)}"
                                    : "${_formatDataLabel(column, row)}",
                                color: Colors.white,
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
                          bodyData: Map.fromEntries([
                            MapEntry(StickyColumn(title: "User 1"), [
                              StickyRow(order: 0, value: 0.00),
                              StickyRow(order: 2, value: 2.00),
                              StickyRow(order: 4, value: true),
                              StickyRow(order: 5, value: 50.00),
                            ]),
                            MapEntry(StickyColumn(title: "User 2"), [
                              StickyRow(order: 0, value: 0.00),
                              StickyRow(order: 2, value: 2.00),
                              StickyRow(order: 5, value: 50.00),
                            ]),
                            MapEntry(StickyColumn(title: "User 3"), [
                              StickyRow(order: 0, value: 0.00),
                              StickyRow(order: 4, value: false),
                              StickyRow(order: 5, value: 50.00),
                            ])
                          ]),
                        ),
                      ),
                    ),
                  ),
              ),
        );
      },
    );
  }
}

String _formatHeaderLabel(HeaderRow headerRow) {
  switch (headerRow.formatType) {
    case HeaderFormatType.amount:
      return headerRow.title + "(L)";
    case HeaderFormatType.percent:
      return headerRow.title + "(%)";
    case HeaderFormatType.numeric:
    case HeaderFormatType.checkBox:
    case HeaderFormatType.yesOrNo:
    case HeaderFormatType.none:
    default:
      return headerRow.title;
  }
}

String _formatDataLabel(HeaderRow column, StickyRow row) {
  if (row.value == null) {
    return "No Data";
  }
  switch (column.formatType) {
    case HeaderFormatType.amount:
      return "${row.value} L";
    case HeaderFormatType.yesOrNo:
      return (row.value as bool) ? "YES" : "NO";

    case HeaderFormatType.percent:
    case HeaderFormatType.numeric:
    case HeaderFormatType.yesOrNo:
    case HeaderFormatType.none:
    default:
      return "${row.value}";
  }
}

String _formatFooterLabel(HeaderRow column, StickyRow row) {
  if (row.value == null) {
    return "No Data";
  }
  switch (column.formatType) {
    case HeaderFormatType.amount:
      return "${row.value} L";

    case HeaderFormatType.percent:
    case HeaderFormatType.yesOrNo:
    case HeaderFormatType.numeric:
    case HeaderFormatType.yesOrNo:
    case HeaderFormatType.none:
    default:
      return "${row.value}";
  }
}
