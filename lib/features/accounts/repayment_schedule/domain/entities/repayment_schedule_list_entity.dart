import "dart:collection";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../account_details/presentation/ui/components/table_widget.dart";
import "./repayment_schedule_entity.dart";

class RepaymentScheduleListEntity {
  List<RepaymentScheduleEntity> repaymentScheduleEntity;

  RepaymentScheduleListEntity({
    this.repaymentScheduleEntity = const [],
  });

  LinkedHashMap<String, List<TableCell>> getRepaymentScheduleDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kInstallmentNo] = [
      TableCell(cellText: kInstallmentDate, isHeader: true),
      TableCell(cellText: kInstallmentAmount, isHeader: true)
    ];
    double total = 0.00;
    repaymentScheduleEntity.forEach((repaymentData) {
      total += (repaymentData.installmentAmount ?? 0.00);
      data["${repaymentData.installmentNo}"] = [
        TableCell(cellText: "${repaymentData.installmentDate}"),
        TableCell(
            cellText:
                "${CommonUtils.formatAmountWithCommas(repaymentData.installmentAmount ?? 0.0)}")
      ];
    });
    data[kTotal] = [
      TableCell(cellText: ""),
      TableCell(
          cellText: "${CommonUtils.formatAmountWithCommas(total)}",
          isBoldText: true)
    ];
    return data;
  }

  LinkedHashMap<String, String> getRepaymentScheduleBasicDetails({
    String? instalmentType,
    double? amountFinanced,
    int? tenure,
    double? rate,
  }) {
    LinkedHashMap<String, String> data = LinkedHashMap();
    data[kInstallmentType] = instalmentType ?? "";
    data[kAmountFinanced] =
        "${CommonUtils.formatAmountWithCommas(amountFinanced ?? 0.00)}";
    data[kTenure] = "${tenure ?? ""}";
    data[kRate] = "${rate ?? "0.0"}";
    return data;
  }
}
