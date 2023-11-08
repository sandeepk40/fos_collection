import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

import "../../../domain/entities/account_details_entity.dart";
import "table_widget.dart";

class LinkedLoanDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  LinkedLoanDetailsWidget({Key? key, required this.accountDetailsEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Constants.kSize16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                  Constants.kSize24, 0, Constants.kSize24, Constants.kSize24),
              child: Text(
                  'Cluster ID (Total # of Accounts): ${accountDetailsEntity.borrowerDetailsEntity?.clusterId}'),
            ),
            TableWidget(
                keyValueHash: accountDetailsEntity.getLinkedLoanDetails()),
          ],
        ),
      ),
    );
  }
}
