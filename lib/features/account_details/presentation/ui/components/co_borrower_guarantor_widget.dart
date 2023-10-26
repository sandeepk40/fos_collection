import 'dart:collection';
import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart';

class CoBorrowerGuarantorWidget extends StatelessWidget {
  const CoBorrowerGuarantorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(Constants.kSize12),
            child: Column(
              children: [
                BlueNudge(description: 'Co-Borrower ${index + 1}'),
                coBorrowerGuarantorListWidget(context),
                verticalDivider(height: 3),
              ],
            ),
          );
        });
  }

  Widget coBorrowerGuarantorListWidget(BuildContext context) {
    LinkedHashMap<String, String> coBorrowerTableData = LinkedHashMap();
    coBorrowerTableData['Name'] = '#LORUM IPSUM';
    coBorrowerTableData['Permenent Address'] =
        '#LORUM IPSUM LORUM IPSUM LORUM IPSUM';
    coBorrowerTableData['Current Address'] =
        '#LORUM IPSUM LORUM IPSUM LORUM IPSUM';
    coBorrowerTableData['Mobile Number'] = 'XXXXXXXXXX';
    return TableWidget(keyValueHash: coBorrowerTableData);
  }

  Widget verticalDivider({double height = 10}) {
    return SizedBox(
      height: height,
    );
  }
}
