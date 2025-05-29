import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../repayment_schedule/presentation/ui/repayment_schedule_view.dart";
import "../../../domain/entities/loan_details_entity.dart";
import "no_data_found_widget.dart";
import "table_widget.dart" as table_widget;

class LoanDetailsWidget extends StatelessWidget {
  const LoanDetailsWidget({super.key, required this.loanDetailsEntity});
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
                    keyValueHash: loanDetailsEntity!.loanDetails(),
                    callBacksMap: getCallBacksMap(),
                  ),
                ],
              ),
            )
          : NoDataFoundWidget(),
    );
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMap.putIfAbsent(0, () => onViewTap);
    callBacksMap.putIfAbsent(kRepaymentScheduleView, () => callBackMap);
    return callBacksMap;
  }

  void onViewTap(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(
      settings: RouteSettings(name: AppRouteNames.repaymentScheduleScreen),
      builder: (context) {
      return RepaymentScheduleScreen(
        hpaNumber: loanDetailsEntity?.hpa ?? "",
        amountFinanced: loanDetailsEntity?.amountFinanced,
        instalmentType: loanDetailsEntity?.instalmentType,
        rate: loanDetailsEntity?.rate,
        tenure: loanDetailsEntity?.tenure,
      );
    }));
  }
}
