import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/no_data_found_widget.dart";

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
                        text: "Cluster ID (Total # of Accounts): ",
                        style: Theme.of(context).textTheme.bodySmall,
                        children: <TextSpan>[
                          TextSpan(
                              text:
                                  "${accountDetailsEntity.customerDetailsEntity?.clusterId}",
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
