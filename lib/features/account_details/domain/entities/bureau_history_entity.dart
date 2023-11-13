import "dart:collection";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

import "../../../../core/constants/app_strings.dart";
import "contact_address_entity.dart";
import "contact_number_entity.dart";

class BureauHistoryEntity {
  BureauHistoryEntity(
      {this.offUsLastPaymentDate,
      this.offUsLastPaymentAmount,
      this.offUsDefaultDate,
      this.offUsDefaultDPD,
      this.productType,
      this.writtenOff,
      this.suitFiledAndWilfulDefaulter,
      this.bureauAddress,
      this.bureauContactDetails});
  String? offUsLastPaymentDate;
  double? offUsLastPaymentAmount;
  String? offUsDefaultDate;
  String? offUsDefaultDPD;
  String? productType;
  String? writtenOff;
  String? suitFiledAndWilfulDefaulter;
  List<ContactAddressEntity>? bureauAddress;
  List<ContactNumberEntity>? bureauContactDetails;

  LinkedHashMap<String, List<TableCell>> getBureauHistoryData() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kOffUsLastPaymentDate] = [
      TableCell(cellText: offUsLastPaymentDate ?? "")
    ];
    data[kOffUsPaymentAmount] = [
      TableCell(cellText: "$offUsLastPaymentAmount")
    ];
    data[kOffUsDefaultDate] = [TableCell(cellText: offUsDefaultDate ?? "")];
    data[kOffUsDefaultDPD] = [TableCell(cellText: offUsDefaultDPD ?? "")];
    data[kProductType] = [TableCell(cellText: productType ?? "")];
    data[kWrittenOff] = [TableCell(cellText: writtenOff ?? "")];
    data[kSuitFiledAndWilfulDefaulter] = [
      TableCell(cellText: suitFiledAndWilfulDefaulter ?? "")
    ];

    data[kBureauAddress] = [TableCell(cellText: kViewAll, isHyperLink: true)];
    data[kBureauContactDetails] = [
      TableCell(cellText: kViewAll, isHyperLink: true)
    ];
    return data;
  }
}
