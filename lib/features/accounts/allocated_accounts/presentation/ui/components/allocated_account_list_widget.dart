import "package:flutter/material.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../allocated_accounts_actions.dart";
import "allocated_account_card.dart";

class AllocatedAccountsListWidget extends StatelessWidget {
  final List<AllocatedAccountEntity> listAccounts;
  final ScrollController scrollController;
  final bool loadMore;
  final AllocatedAccountsActions? allocatedAccountsActions;
  final bool? acceptanceAllocation;
  final bool? isFocusCustomer;

  const AllocatedAccountsListWidget(
      {super.key,
      required this.listAccounts,
      required this.scrollController,
      required this.loadMore,
      this.isFocusCustomer,
      this.acceptanceAllocation = false,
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
          isFocusCustomer: isFocusCustomer,
          focusCustomerTag: listAccounts[index].focusCustomerTag,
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
          contactNumberEntity: listAccounts[index].contactNumberList ?? [],
          is3BrokenPTP: listAccounts[index].is3BrokenPTP ?? false,
          hasLinkedLoan: listAccounts[index].hasLinkedLoan ?? false,
          acceptanceAllocation: acceptanceAllocation,
          openAgeing: listAccounts[index].openingAgeing,
          currentAgeing: listAccounts[index].currentAgeing,
          onTapCard: () {
            allocatedAccountsActions?.onCardTap(
                loanAccountNumber: listAccounts[index].loanAccountNumber,
                contactNumberList: listAccounts[index].contactNumberList,
                contactAddressList: listAccounts[index].addressEntity,
                userName: listAccounts[index].accountName,
                customerEmail: listAccounts[index].customerEmail,
                legalInitiated: listAccounts[index].legalInitiated);
          },
          penalCharges: listAccounts[index].penalCharges,
        );
      },
    );
  }
}
