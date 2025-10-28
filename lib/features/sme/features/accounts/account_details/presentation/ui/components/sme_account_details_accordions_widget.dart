import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "sme_accordion_item_widget.dart";

class SmeAccountDetailsAccordionsWidget extends StatelessWidget {
  final AccountDetailsEntity entity;

  SmeAccountDetailsAccordionsWidget({
    super.key,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: entity.accordionsEntity?.length ?? 0,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SmeAccodionItemWidget(
              context: context,
              index: index,
              accordions: entity.accordionsEntity ?? [],
              entity: entity,
            ),
            const SizedBox(
              height: Constants.kPadding16,
            )
          ],
        );
      },
    );
  }
}
