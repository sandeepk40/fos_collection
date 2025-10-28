import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../../../core/components/no_data_found_widget.dart";
import "../../../../../../../accounts/account_details/domain/entities/loan_details_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/table_widget.dart"
    as table_widget;

class SmeLoanDetailsWidget extends StatelessWidget {
  const SmeLoanDetailsWidget({super.key, required this.loanDetailsEntity});
  final LoanDetailsEntity? loanDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: loanDetailsEntity != null
          ? SingleChildScrollView(
              child: Column(
                children: [
                  table_widget.TableWidget(
                    keyValueHash: loanDetailsEntity!.smeLoanDetails(),
                  ),
                ],
              ),
            )
          : NoDataFoundWidget(),
    );
  }
}
