import "dart:collection";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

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
  List<BureauAddressEntity>? bureauAddress;
  List<BureauContactDetailsEntity>? bureauContactDetails;

  LinkedHashMap<String, List<TableCell>> getBureauHistoryData() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data["Off-us last payment date"] = [
      TableCell(cellText: offUsLastPaymentDate ?? "")
    ];
    data["Off-us payment amount"] = [
      TableCell(cellText: "$offUsLastPaymentAmount")
    ];
    data['"Off-us default date"'] = [
      TableCell(cellText: offUsDefaultDate ?? "")
    ];
    data["Off-us default DPD"] = [TableCell(cellText: offUsDefaultDPD ?? "")];
    data["Product type"] = [TableCell(cellText: productType ?? "")];
    data["Written off"] = [TableCell(cellText: writtenOff ?? "")];
    data["Suit field & wilful defaulter"] = [
      TableCell(cellText: suitFiledAndWilfulDefaulter ?? "")
    ];

    data["Bureau address"] = [
      TableCell(cellText: "View All", isHyperLink: true)
    ];
    data["Bureau contact details"] = [
      TableCell(cellText: "View All", isHyperLink: true)
    ];
    return data;
  }
}

class BureauAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;

  BureauAddressEntity(
      {this.addressLine1, this.addressLine2, this.city, this.state});

  String address() {
    return "$addressLine1, $addressLine2, $city, $state";
  }
}

class BureauContactDetailsEntity {
  String? mobileNumber;
  String? altMobileNumber;

  BureauContactDetailsEntity({
    this.mobileNumber,
    this.altMobileNumber,
  });
}
