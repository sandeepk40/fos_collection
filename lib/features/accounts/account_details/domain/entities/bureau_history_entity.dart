import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../presentation/ui/components/table_widget.dart";
import "contact_address_entity.dart";

class BureauHistoryEntity {
  BureauHistoryEntity(
      {this.offUsLastPaymentDate,
      this.offUsLastPaymentAmount,
      this.offUsDefaultDate,
      this.offUsDefaultDPD,
      this.productType,
      this.writtenOff = false,
      this.suitFiledAndWilfulDefaulter = false,
      this.bureauAddress,
      this.bureauContactDetails,
      this.bureauAsOnDate});
  String? offUsLastPaymentDate;
  double? offUsLastPaymentAmount;
  String? offUsDefaultDate;
  String? bureauAsOnDate;
  int? offUsDefaultDPD;
  String? productType;
  bool writtenOff;
  bool suitFiledAndWilfulDefaulter;
  List<ContactAddressEntity>? bureauAddress;
  List<ContactNumberEntity>? bureauContactDetails;

  LinkedHashMap<String, List<TableCell>> getBureauHistoryData() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kOffUsLastPaymentDate] = [
      TableCell(cellText: offUsLastPaymentDate ?? "")
    ];
    data[kOffUsPaymentAmount] = [
      TableCell(
          cellText:
              "${CommonUtils.formatAmountWithCommas(offUsLastPaymentAmount ?? 0.00)}")
    ];
    data[kOffUsDefaultDate] = [TableCell(cellText: offUsDefaultDate ?? "")];
    data[kOffUsDefaultDPD] = [
      TableCell(cellText: (offUsDefaultDPD ?? 0).toString())
    ];
    data[kProductType] = [TableCell(cellText: productType ?? "")];
    data[kWrittenOff] = [TableCell(cellText: writtenOff ? "Yes" : "No")];
    data[kSuitFiledAndWilfulDefaulter] = [
      TableCell(cellText: suitFiledAndWilfulDefaulter ? "Yes" : "No")
    ];

    data[kBureauAddress] = [TableCell(cellText: kViewAll, isHyperLink: true)];
    data[kBureauContactDetails] = [
      TableCell(cellText: kViewAll, isHyperLink: true)
    ];
    return data;
  }
}
