import 'package:fos_collection/core/collection_enums.dart';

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
