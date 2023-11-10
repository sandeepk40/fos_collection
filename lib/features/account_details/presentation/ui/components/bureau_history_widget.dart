import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

class BureauHistoryWidget extends StatelessWidget {
  const BureauHistoryWidget({Key? key, required this.accountDetailsEntity})
      : super(key: key);
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Constants.kSize16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: Constants.kSize24),
              child: Text("Bureau details as on  02 Apr 2023"),
            ),
            if (accountDetailsEntity.bureauHistoryEntity != null)
              TableWidget(
                  keyValueHash: accountDetailsEntity.bureauHistoryEntity!
                      .getBureauHistoryData()),
          ],
        ),
      ),
    );
  }
}
