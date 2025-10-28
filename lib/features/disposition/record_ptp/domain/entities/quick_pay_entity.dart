class QuickPayData {
  String hpaNo;
  String phoneNumber;
  double penalCharges;
  double crcAmount;
  double emiAmount;

  QuickPayData({
    required this.hpaNo,
    required this.phoneNumber,
    required this.penalCharges,
    required this.crcAmount,
    required this.emiAmount,
  });

  Map<String, dynamic> toJson() {
    return {
      "hpaNo": hpaNo,
      "phoneNumber": phoneNumber,
      "penalCharges": penalCharges,
      "crcAmount": crcAmount,
      "emiAmount": emiAmount,
    };
  }

  factory QuickPayData.fromJson(Map<String, dynamic> json) {
    return QuickPayData(
      hpaNo: json["hpaNo"] as String? ?? "",
      phoneNumber: json["phoneNumber"] as String? ?? "",
      penalCharges: (json["penalCharges"] as num?)?.toDouble() ?? 0.0,
      crcAmount: (json["crcAmount"] as num?)?.toDouble() ?? 0.0,
      emiAmount: (json["emiAmount"] as num?)?.toDouble() ?? 0.0,
    );
  }
}
