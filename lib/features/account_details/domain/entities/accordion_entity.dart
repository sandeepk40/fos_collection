import 'package:equatable/equatable.dart';

class AccordionEntity with EquatableMixin {
  bool isEnable;
  bool isExpanded;
  String title;
  AccAccordionType accordionType;

  AccordionEntity(
      {required this.isEnable,
      required this.isExpanded,
      required this.title,
      required this.accordionType});

  @override
  List<Object?> get props => [isEnable, isExpanded, title, accordionType];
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
