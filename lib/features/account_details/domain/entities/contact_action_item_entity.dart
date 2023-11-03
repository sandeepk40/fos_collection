import 'package:flutter/cupertino.dart';
import 'package:fos_collection/core/collection_enums.dart';

class ContactActionItemEntity {
  IconData iconData;
  bool isEnabled;
  String label;
  ContactActionItemType contactActionItemType;

  ContactActionItemEntity(
      {required this.iconData,
      this.isEnabled = true,
      required this.label,
      required this.contactActionItemType});
}
