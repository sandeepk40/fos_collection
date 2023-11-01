import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:fos_collection/features/account_details/domain/entities/contact_action_item_entity.dart';

class CustomerDetailsEntity {
  String? photo;
  String? firstName;
  String? middleName;
  String? lastName;
  String? clusterId;
  List<ContactActionItemEntity> contactActionItemModelList = [
    ContactActionItemEntity(
        iconData: FOSIcons.phone_icon, label: "Call", isEnabled: true),
    ContactActionItemEntity(
        iconData: FOSIcons.whatsapp_icon, label: "WhatsApp"),
    ContactActionItemEntity(iconData: FOSIcons.phone_icon, label: "SMS"),
    ContactActionItemEntity(iconData: FOSIcons.phone_icon, label: "Location"),
    ContactActionItemEntity(
        iconData: FOSIcons.phone_icon, label: "View Stat\nCard"),
    ContactActionItemEntity(
        iconData: FOSIcons.do_insurance_icon, label: "Record PTP/MOM"),
    ContactActionItemEntity(
        iconData: FOSIcons.phone_icon, label: "Collect payment"),
    ContactActionItemEntity(
        iconData: FOSIcons.phone_icon, label: "Payment link"),
  ];

  String name() {
    return '$firstName $middleName $lastName';
  }

  CustomerDetailsEntity(
      {this.photo,
      this.firstName,
      this.middleName,
      this.lastName,
      this.clusterId});
}
