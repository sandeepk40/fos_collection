import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";

import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "widgets/roll_rate_table_widget.dart" as table_widget;
import "widgets/roll_rate_table_widget.dart";

class RollRateScreen extends StatelessWidget {
  RollRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String>? chipItems = [
      "All",
      "0",
      "1",
      "2",
      "3",
      "4-12",
      "13-18",
      "18+"
    ];
    LinkedHashMap<String, List<table_widget.TableCell>> tableData2 =
        LinkedHashMap();
    tableData2["Parameters"] = [
      table_widget.TableCell(cellText: "No of cases",isHeader: true),
      table_widget.TableCell(cellText: "Percentage",isHeader: true)
    ];
    tableData2["Forward Flow"] = [
      table_widget.TableCell(cellText: "20",isBoldText: true),
      table_widget.TableCell(cellText: "XX%",isBoldText: true)
    ];
    tableData2["Roll back"] = [
      table_widget.TableCell(cellText: "20",isBoldText: true),
      table_widget.TableCell(cellText: "XX%",isBoldText: true)
    ];
    tableData2["Normalised"] = [
      table_widget.TableCell(cellText: "20",isBoldText: true),
      table_widget.TableCell(cellText: "XX%",isBoldText: true)
    ];
    tableData2["Stabilised"] = [
      table_widget.TableCell(cellText: "20",isBoldText: true),
      table_widget.TableCell(cellText: "XX%",isBoldText: true)
    ];

    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          "Roll Rate",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [],
              onItemSelected: (onItemSelected) {})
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
                vertical: Constants.kPadding16,
                horizontal: Constants.kPadding8),
            child: ApplicationChipWidget<dynamic>(
              title: "",
              isMandatory: false,
              spacing: Constants.kPadding8,
              options: chipItems ?? [],
              chipLabelBuilder: (dynamic name) {
                return name.toString().capitalize();
              },
              chipSuperScriptBuilder: (dynamic option) => null,
              defaultSelection: chipItems.first,
              onChipSelection: (dynamic val) {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                left: Constants.kPadding16, top: Constants.kPadding16),
            child: Text(
              "Total no. of contracts: 80",
              style: TextStyle(
                  fontSize: Constants.kSize14,
                  fontWeight: FontWeight.w600,
                  color: context.getColor(AppColor.primary_black)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Constants.kPadding16),
            child: RollRateTableWidget(
              keyValueHash: tableData2,
            ),
          ),
        ],
      ),
    );
  }
}
