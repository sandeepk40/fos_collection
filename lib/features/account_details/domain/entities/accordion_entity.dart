import 'package:equatable/equatable.dart';
import 'package:fos_collection/core/collection_enums.dart';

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
