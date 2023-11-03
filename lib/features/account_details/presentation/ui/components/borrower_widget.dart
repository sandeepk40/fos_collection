import 'dart:collection';

import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart';

class BorrowerWidget extends StatelessWidget {
  final String tableHeading;
  final LinkedHashMap<String, String>? borrowerTableData;
  const BorrowerWidget(
      {super.key, required this.borrowerTableData, required this.tableHeading});

  @override
  Widget build(BuildContext context) {
    return borrowerTableData != null
        ? borrowerTableWidget()
        : noDataFoundWidget();
  }

  Widget borrowerTableWidget() {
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

  Widget noDataFoundWidget() {
    return const Center(
      child: Text('No Data Found!'),
    );
  }
}
