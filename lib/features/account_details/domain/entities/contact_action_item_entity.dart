import 'package:flutter/cupertino.dart';

class ContactActionItemEntity {
  IconData iconData;
  bool isEnabled;
  String label;
  ContactActionItemType contactActionItemType;

  ContactActionItemEntity({
    required this.iconData,
    this.isEnabled = true,
    required this.label,
    required this.contactActionItemType
  });
}

enum ContactActionItemType{
  call,
  whatsApp,
  sms,
  location,
  viewStatCard,
  recordPTPMOM,
  collectPayment,
  paymentLink
}

