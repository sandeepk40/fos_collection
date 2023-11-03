import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:fos_collection/core/collection_enums.dart';

class ContactActionItemEntity with EquatableMixin {
  IconData iconData;
  bool isEnabled;
  String label;
  ContactActionItemType contactActionItemType;

  ContactActionItemEntity(
      {required this.iconData,
      this.isEnabled = true,
      required this.label,
      required this.contactActionItemType});

  @override
  List<Object?> get props =>
      [iconData, isEnabled, label, contactActionItemType];
}



