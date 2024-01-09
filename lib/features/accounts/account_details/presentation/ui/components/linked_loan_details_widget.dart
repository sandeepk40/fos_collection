import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "no_data_found_widget.dart";

import "../../../domain/entities/account_details_entity.dart";
import "table_widget.dart";

class LinkedLoanDetailsWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  LinkedLoanDetailsWidget({Key? key, required this.accountDetailsEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return accountDetailsEntity.linkedLoanEntity != null &&
            accountDetailsEntity.linkedLoanEntity!.isNotEmpty
        ? Padding(
            padding: EdgeInsets.all(Constants.kSize16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: Constants.kSize24),
                    child: RichText(
                      text: TextSpan(
                        text: "${context.allocatedAccountLocalization.clusterIdText}: ",
                        style: Theme.of(context).textTheme.bodySmall,
                        children: <TextSpan>[
                          TextSpan(
                              text:
                                  "${accountDetailsEntity.customerDetailsEntity?.clusterId} (${accountDetailsEntity.linkedLoanEntity?.length})",
                              style: Theme.of(context).textTheme.labelMedium),
                        ],
                      ),
                    ),
                  ),
                  TableWidget(
                      keyValueHash:
                          accountDetailsEntity.getLinkedLoanDetails()),
                ],
              ),
            ),
          )
        : const NoDataFoundWidget();
  }
}
