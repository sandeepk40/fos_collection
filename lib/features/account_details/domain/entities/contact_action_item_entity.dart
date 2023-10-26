import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:flutter/cupertino.dart';

class ContactActionItemEntity {
  IconData iconData;
  bool isEnabled;
  String label;
  ContactActionItemEntity({
    required this.iconData,
    this.isEnabled = true,
    required this.label,
  });
}
