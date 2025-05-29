import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../domain/entities/accordion_entity.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "accordion_item_content.dart";
import "accordion_widget.dart";

class AccodionItemWidget extends StatelessWidget {
  final BuildContext context;
  final int index;
  final List<AccordionEntity> accordions;
  final AccountDetailsEntity entity;
  final List<ContactNumberEntity>? listContactNumber;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  final Function(PaymentHistoryEntity? paymentHistoryEntity)
      onPennyDropYesButtonTapped;
  final Function(PaymentHistoryItemEntity) viewReceiptCallback;

  const AccodionItemWidget({
    super.key,
    required this.context,
    required this.index,
    required this.accordions,
    required this.entity,
    required this.listContactNumber,
    required this.printData,
    required this.onPennyDropYesButtonTapped,
    required this.viewReceiptCallback,
  });

  @override
  Widget build(BuildContext context) {
    return AccordionWidget(
      onExpansionChanged: (isExpanded) {
        context.read<AccountDetailsBloc>().add(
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
              isEnableLoanDetailsOffline(entity, index) ||
              isEnablefILocationHistoryOffline(entity, index) ||
              isEnableVehicleDetailsOffline(entity, index) ||
              isEnableBorrowerOffline(entity, index)),
      title: accordions[index].title,
      content: AccordionItemContent(
        entity: entity,
        index: index,
        listContactNumber: listContactNumber,
        printData: printData,
        onPennyDropYesButtonTapped: onPennyDropYesButtonTapped,
        viewReceiptCallback: viewReceiptCallback,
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

  bool isEnableVehicleLocationsOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.vehicleLocationHistory;
  }

  bool isEnablefILocationHistoryOffline(
      AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.fILocationHistory;
  }

  bool isEnableVehicleDetailsOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.vehicleCollateralDetails;
  }

  bool isEnableBorrowerOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.borrowerDetails;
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
