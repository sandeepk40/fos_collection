import 'dart:collection';

import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/no_data_found_widget.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart';

class BorrowerWidget extends StatelessWidget {
  const BorrowerWidget(
      {super.key, required this.borrowerTableData, required this.tableHeading});
  final String tableHeading;
  final LinkedHashMap<String, String>? borrowerTableData;

  @override
  Widget build(BuildContext context) {
    return borrowerTableData != null
        ? BorrowerTableWidget(
            borrowerTableData: borrowerTableData,
            tableHeading: tableHeading,
          )
        : const NoDataFoundWidget();
  }
}

class BorrowerTableWidget extends StatelessWidget {
  const BorrowerTableWidget(
      {Key? key, required this.borrowerTableData, required this.tableHeading})
      : super(key: key);
  final String tableHeading;
  final LinkedHashMap<String, String>? borrowerTableData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            BlueNudge(description: tableHeading),
            const SizedBox(
              height: Constants.kPadding4,
            ),
            TableWidget(keyValueHash: borrowerTableData!),
          ],
        ),
      ),
    );
  }
}
