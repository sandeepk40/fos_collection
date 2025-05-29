import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/gestures.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../linked_loan/presentation/ui/linked_loan_screen.dart";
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
                        text:
                            "${context.allocatedAccountLocalization.clusterIdText}: ",
                        style: Theme.of(context).textTheme.bodySmall,
                        children: <TextSpan>[
                          TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = isLinkedLoanDisable()
                                    ? null
                                    : () {
                                        if (accountDetailsEntity
                                                .getLinkedLoanDetailsCount() >
                                            1) {
                                          _openOtherLoanDetails(
                                              accountDetailsEntity);
                                        }
                                      },
                              text:
                                  "${accountDetailsEntity.customerDetailsEntity?.clusterId} (${accountDetailsEntity.getLinkedLoanDetailsCount()})",
                              style: TextStyle(
                                color: context.getColor(handleLinkedLoanLabel()
                                    ? AppColor.secondary_blue
                                    : AppColor.primary_dark_grey),
                              )),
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

  bool handleLinkedLoanLabel() {
    if (accountDetailsEntity.getLinkedLoanDetailsCount() > 1 &&
        isLinkedLoanDisable()) {
      return false;
    }

    if (accountDetailsEntity.getLinkedLoanDetailsCount() > 1) {
      return true;
    }

    return true;
  }

  bool isLinkedLoanDisable() {
    return accountDetailsEntity.isUserHasLimitedAccess ?? false;
  }

  Future<void> _openOtherLoanDetails(
      AccountDetailsEntity accountDetailsEntity) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
          builder: (context) {
      return LinkedLoanScreen(
        accountDetailsEntity: accountDetailsEntity,
      );
    }));
  }
}
