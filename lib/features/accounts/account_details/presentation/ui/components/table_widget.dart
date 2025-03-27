import "dart:collection";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class TableWidget extends StatefulWidget {
  final LinkedHashMap<String, List<TableCell>> keyValueHash;
  final Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap;
  final bool isOffline;

  const TableWidget(
      {super.key,
      required this.keyValueHash,
      this.callBacksMap,
      this.isOffline = false});

  @override
  State<TableWidget> createState() => _TableWidgetState();
}

class _TableWidgetState extends State<TableWidget> {
  LinkedHashMap<String, List<TableCell>> dataRows = LinkedHashMap();

  @override
  void initState() {
    dataRows = widget.keyValueHash;
    setupCallbacks();
    super.initState();
  }

  void setupCallbacks() {
    try {
      widget.callBacksMap?.forEach((rowKey, valueMap) {
        List<TableCell>? tableCells = dataRows[rowKey];
        if (tableCells != null) {
          valueMap?.forEach((key, value) {
            if (key >= 0 && key < tableCells.length) {
              var tableCell = tableCells[key].copyWith(onTap: value);
              tableCells.removeAt(key);
              tableCells.insert(key, tableCell);
              dataRows[rowKey] = tableCells;
            }
          });
        }
      });
    } on Exception catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    late List<TableRow> tableRows = [];
    dataRows.forEach((key, value) {
      tableRows.add(_buildTableRow(context, key, value, widget.isOffline));
      List<Widget> dividers = [];
      dividers.add(verticalDivider());
      for (var _ in value) {
        dividers.add(verticalDivider());
      }
      tableRows.add(TableRow(children: dividers));
    });
    return Table(
        textBaseline: TextBaseline.alphabetic,
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: tableRows);
  }

  Widget verticalDivider({double height = 3}) {
    return SizedBox(
      height: height,
    );
  }
}

TableRow _buildTableRow(
    BuildContext context, String key, List<TableCell> values, bool isOffline) {
  List<Widget> tableCells = [];
  bool isHeader = false;
  for (var value in values) {
    isHeader = value.isHeader ?? false;
    tableCells.add(Padding(
      padding: const EdgeInsets.all(Constants.kPadding12),
      child: InkWell(
        onTap: value.cellText.isNotEmpty && value.onTap != null
            ? () {
                value.onTap!(context);
              }
            : null,
        child: Text(value.cellText,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight:
                      (value.isBoldText ?? false) || (value.isHeader ?? false)
                          ? (value.isHeader ?? false
                              ? FontWeight.bold
                              : FontWeight.w500)
                          : FontWeight.w400,
                  // decoration: value.isHyperLink ?? false
                  //     ? TextDecoration.underline
                  //     : TextDecoration.none,
                  color: value.textColor ??
                      context.getColor(value.isHyperLink ?? false
                          ? isOffline
                              ? AppColor.primary_dark_grey
                              : AppColor.secondary_blue
                          : (value.isHeader ?? false
                              ? AppColor.primary_black
                              : AppColor.primary_dark_grey)),
                )),
      ),
    ));
  }
  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
      boxShadow: [
        BoxShadow(
          color: context
              .getColor(isHeader
                  ? AppColor.secondary_light_blue2
                  : AppColor.primary_background_white)
              .withOpacity(isHeader ? 1 : 0.1),
          blurRadius: Constants.kBorderRadius10,
        ),
      ],
      border: Border.all(
          color: context.getColor(
        AppColor.primary_light_grey1,
      )),
    ),
    children: [
      Padding(
        padding: const EdgeInsets.all(Constants.kPadding12),
        child: Text(key,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: isHeader ? FontWeight.bold : FontWeight.w500,
                  color: context.getColor(AppColor.primary_black),
                )),
      ),
      ...tableCells
    ],
  );
}

class TableCell {
  final Color? textColor;
  final void Function(BuildContext)? onTap;
  final bool? isHyperLink;
  final String cellText;
  final bool? isBoldText;
  final bool? isHeader;

  TableCell(
      {this.textColor,
      this.onTap,
      this.isHyperLink,
      required this.cellText,
      this.isBoldText,
      this.isHeader});

  TableCell copyWith({void Function(BuildContext)? onTap}) {
    return TableCell(
        cellText: cellText,
        isHyperLink: isHyperLink,
        textColor: textColor,
        isBoldText: isBoldText,
        isHeader: isHeader,
        onTap: onTap ?? this.onTap);
  }
}
