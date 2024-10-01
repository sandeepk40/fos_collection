import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class AccordionEntity extends Equatable {
  final bool isEnable;
  final bool isExpanded;
  final String title;
  final AccAccordionType accordionType;

  AccordionEntity(
      {required this.isEnable,
      required this.isExpanded,
      required this.title,
      required this.accordionType});

  AccordionEntity copyWith(
      {bool? isEnable,
      bool? isExpanded,
      String? title,
      AccAccordionType? accordionType}) {
    return AccordionEntity(
        isEnable: isEnable ?? this.isEnable,
        isExpanded: isExpanded ?? this.isExpanded,
        title: title ?? this.title,
        accordionType: accordionType ?? this.accordionType);
  }

  @override
  List<Object?> get props => [isEnable, isExpanded, title, accordionType];
}
