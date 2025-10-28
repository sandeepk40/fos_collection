import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../../core/collection_enums.dart";
import "../../../../../../../accounts/account_details/domain/entities/accordion_entity.dart";
import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../bloc/sme_account_details_bloc.dart";
import "sme_accordion_widget.dart";
import "sme_accordion_item_content.dart";

class SmeAccodionItemWidget extends StatelessWidget {
  final BuildContext context;
  final int index;
  final List<AccordionEntity> accordions;
  final AccountDetailsEntity entity;

  const SmeAccodionItemWidget({
    super.key,
    required this.context,
    required this.index,
    required this.accordions,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return SmeAccordionWidget(
      onExpansionChanged: (isExpanded) {
        context.read<SmeAccountDetailsBloc>().add(
              AccountAccordionExpandEvent(
                isExpanded: isExpanded,
                accordionIndex: index,
                accordionType: entity.accordionsEntity![index].accordionType,
              ),
            );
      },
      isEnable: accordions[index].isEnable &&
          (!(entity.isOffline ?? false) ||
              isEnableOffline(entity, index) ||
              isEnableLoanDetailsOffline(entity, index)),
      title: accordions[index].title,
      content: SmeAccordionItemContent(
        entity: entity,
        index: index,
      ),
      isExpanded: accordions[index].isExpanded,
      contentHeight:
          setContentHeight(entity.accordionsEntity![index].accordionType),
    );
  }

  bool isEnableOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.paymentHistory;
  }

  bool isEnableLoanDetailsOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.loanDetails;
  }

  double? setContentHeight(AccAccordionType content) {
    switch (content) {
      case AccAccordionType.vehicleCollateralDetails:
        return 210;
      case AccAccordionType.locationHistory:
        return 120;
      case AccAccordionType.legalHistory:
        return 210;
      case AccAccordionType.fILocationHistory:
        return 120;
      case AccAccordionType.vehicleLocationHistory:
        return 180;
      default:
        return null;
    }
  }
}
