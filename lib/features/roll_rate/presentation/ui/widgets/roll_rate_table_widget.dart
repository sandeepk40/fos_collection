import "dart:collection";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class RollRateTableWidget extends StatelessWidget {
  final LinkedHashMap<String, List<TableCell>> keyValueHash;
  RollRateTableWidget({required this.keyValueHash});

  @override
  Widget build(BuildContext context) {
    late List<TableRow> tableRows = [];
    keyValueHash.forEach((key, value) {
      tableRows.add(_buildTableRow(context, key, value));
      List<Widget> dividers = [];
      dividers.add(verticalDivider(context));
      for (var element in value) {
        dividers.add(verticalDivider(context));
      }
      tableRows.add(TableRow(children: dividers));
    });
    return Card(
      elevation: 3,
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.only(left: Constants.kPadding12,right: Constants.kPadding12),
        child: Table(
            textBaseline: TextBaseline.alphabetic,
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: tableRows),
      ),
    );
  }

  Widget verticalDivider(BuildContext context,{double height = 12}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.getColor(
              AppColor.primary_light_grey1,
            ),
          ),
        ),
      ),
    );
  }
}

TableRow _buildTableRow(
    BuildContext context, String key, List<TableCell> values) {
  List<Widget> tableCells = [];
  bool isHeader = false;

  FontWeight fontWeight(TableCell value) {
    if (value.isBoldText ?? false) {
      return FontWeight.bold;
    } else {
      return FontWeight.w300;
    }
  }

  for (var value in values) {
    isHeader = value.isHeader ?? false;
    tableCells.add(Padding(
      padding: const EdgeInsets.all(Constants.kPadding12),
      child: Text(value.cellText,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: fontWeight(value),
                color: value.textColor ??
                    context.getColor(value.isHeader ?? false
                        ? AppColor.primary_black
                        : AppColor.primary_dark_grey),
              )),
    ));
  }
  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.all(Constants.kPadding12),
        child: Text(key,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.getColor(AppColor.primary_black),
                )),
      ),
      ...tableCells
    ],
  );
}

class TableCell {
  final Color? textColor;
  final String cellText;
  final bool? isBoldText;
  final bool? isHeader;

  TableCell(
      {this.textColor, required this.cellText, this.isBoldText, this.isHeader});

  TableCell copyWith({void Function(BuildContext)? onTap}) {
    return TableCell(
        cellText: cellText,
        textColor: textColor,
        isBoldText: isBoldText,
        isHeader: isHeader);
  }
}
