import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/utils/common_utils.dart";
import "../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../bloc/allocated_accounts_bloc.dart";
import "../allocated_accounts_actions.dart";
import "allocated_account_card.dart";

class AllocatedAccountsListWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final ScrollController scrollController;
  final bool loadMore;
  final AllocatedAccountsActions? allocatedAccountsActions;

  const AllocatedAccountsListWidget(
      {super.key,
      required this.listAccounts,
      required this.scrollController,
      required this.loadMore,
      this.allocatedAccountsActions});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      controller: scrollController,
      itemCount: listAccounts.length,
      padding: EdgeInsets.only(bottom: 24),
      itemBuilder: (BuildContext context, int index) {
        return AllocatedAccountCard(
          accountName: listAccounts[index].accountName,
          loanAccountNumber: listAccounts[index].loanAccountNumber,
          amount: listAccounts[index].amount,
          currentDemand: CommonUtils.formatAmountWithCommas(
              listAccounts[index].currentDemand ?? 0),
          riskType: listAccounts[index].riskType,
          dDate: listAccounts[index].dDate,
          ccReferred: listAccounts[index].ccReferred,
          openingDPD: listAccounts[index].openingDPD,
          currentDPD: listAccounts[index].currentDPD,
          lastEmiDate: listAccounts[index].lastEmiDate,
          caseType: listAccounts[index].caseType!,
          riskRatingText: listAccounts[index].riskRatingText,
          riskRatingColor: listAccounts[index].riskRatingColor!,
          onTapCard: () {
            allocatedAccountsActions?.onCardTap(
                listAccounts[index].loanAccountNumber,
                listAccounts[index].contactNumberList,
                listAccounts[index].isIndividual ?? false
                    ? listAccounts[index].accountName
                    : listAccounts[index].entityName,
                listAccounts[index].customerEmail);
          },
          onCallIconTap: () {
            if (listAccounts[index].contactNumberList != null) {
              context.read<AllocatedAccountsBloc>().add(DecideOnlineCallEvent(
                  contactNumberEntity: listAccounts[index].contactNumberList!,
                  hpaNumber: listAccounts[index].loanAccountNumber));
            }
          },
        );
      },
    );
  }
}
