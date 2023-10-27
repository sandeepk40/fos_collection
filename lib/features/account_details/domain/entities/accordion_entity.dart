class AccordionEntity {
  bool isEnable;
  bool isExpanded;
  String title;
  AccAccordionType accordionType;

  AccordionEntity(
      {required this.isEnable,
      required this.isExpanded,
      required this.title,
      required this.accordionType});
}

enum AccAccordionType {
  borrorwerCoborrower,
  paymentDetails,
  vehicleCollateralDetails,
  linkedLoanDetails,
  legalHistory,
  paymentHistory,
  locationHistory,
  bureauHistory
}
