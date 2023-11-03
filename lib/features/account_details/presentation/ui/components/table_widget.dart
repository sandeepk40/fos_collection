import 'dart:collection';
import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';

class TableWidget extends StatefulWidget {
  final LinkedHashMap<String, String> keyValueHash;

  const TableWidget({super.key, required this.keyValueHash});

  @override
  _TableWidgetState createState() => _TableWidgetState();
}

class _TableWidgetState extends State<TableWidget> {
  LinkedHashMap<String, String> dataRows = LinkedHashMap();

  @override
  void initState() {
    dataRows = widget.keyValueHash;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    late List<TableRow> tableRows = [];
    dataRows.forEach((key, value) {
      tableRows.add(_buildTableRow(context, key, value));
      tableRows.add(TableRow(children: [verticalDivider(), verticalDivider()]));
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

TableRow _buildTableRow(BuildContext context, String key, String value) {
  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
      boxShadow: [
        BoxShadow(
          color: context
              .getColor(AppColor.primary_background_white)
              .withOpacity(0.1),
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
                  color: context.getColor(AppColor.primary_shadow_black),
                )),
      ),
      Padding(
        padding: const EdgeInsets.all(Constants.kPadding12),
        child: Text(value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.getColor(AppColor.primary_shadow_black),
                )),
      ),
    ],
  );
}
