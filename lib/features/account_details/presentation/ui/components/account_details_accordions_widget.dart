import 'package:dls/assets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/account_details/domain/entities/accordion_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';
import 'package:fos_collection/features/account_details/presentation/bloc/account_details_bloc.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/accordion_widget.dart';
import 'package:fos_collection/features/account_details/presentation/ui/components/borrower_coborrower_widget.dart';

class AccountDetailsAccordionsWidget extends StatelessWidget {
  final AccountDetailsEntity entity;
  const AccountDetailsAccordionsWidget({super.key, required this.entity});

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
              accordionItemWidget(
                  context, index, entity.accordionsEntity ?? [], entity),
              const SizedBox(
                height: Constants.kPadding16,
              )
            ],
          );
        });
  }

  Widget accordionItemWidget(BuildContext context, int index,
      List<AccordionEntity> accordions, AccountDetailsEntity entity) {
    return AccordionWidget(
      onExpansionChanged: (isExpanded) {
        context.read<AccountDetailsBloc>().add(AccountAccordionExpandEvent(
            isExpanded: isExpanded, accordionIndex: index));
      },
      isEnable: accordions[index].isEnable && !(entity.isOffline ?? false),
      title: accordions[index].title,
      content: accordionItemContent(index, entity),
      isExpanded: accordions[index].isExpanded,
    );
  }

  Widget accordionItemContent(int index, AccountDetailsEntity entity) {
    switch (entity.accordionsEntity![index].accordionType) {
      case AccAccordionType.borrorwerCoborrower:
        return BorrowerCoBorrowerWidget(entity: entity);
      case AccAccordionType.paymentDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.vehicleCollateralDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.linkedLoanDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.legalHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.paymentHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.locationHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.bureauHistory:
        // TODO: Handle this case.
        break;
    }
    return const SizedBox();
  }
}
