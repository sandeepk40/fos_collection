import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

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

enum ContactActionItemType {
  call,
  whatsApp,
  sms,
  location,
  viewStatCard,
  recordPTPMOM,
  collectPayment,
  paymentLink
}
